# voidlily dotfiles

## new mac bootstrap

1. install desired mac apps like firefox, ghostty, etc
1. install git/xcode devtools - `sudo xcode-select --install`
1. install determinate nix
1. `git clone` this repo
1. copy `systems/aarch64-darwin` to new system matching the hostname
1. edit username as necessary
1. `nix run "nixpkgs#nh" darwin switch`
1. `jj git init` - we're set up

## notes

antislop database: https://codeberg.org/ethical-foss/open-slopware

many things will hit this, consider alternatives when available

this is a work in progress and many things i use on a day to day may not have alternatives

## key management

### renewal

1. retrieve master key from usb drive
1. `gpg --import master-secret-key.gpg`
1. `gpg --edit-key <secret key id>`
1. update expiry, save, quit
1. export pubkey: `gpg --export -a <email> > gpg-pubkey.asc` - save in version control
1. export keys to usb drive: `gpg --export-secret-keys <key id> > master-secret-key.gpg`
1. export subkeys to usb drive: `gpg --export-secret-subkeys <key id> > subkeys.gpg`
1. delete secret key from host: `gpg --delete-secret-keys <key id>`

### enrollment

#### gpg

configure the yubikey, admin pin etc
1. `gpg --edit-card`
1. `gpg --change-pin` - update user and admin pins, user is min 6 digits, admin
   is min 8 digits, defaults are 123456 and 12345678

new subkey:
1. create new subkey
1. `gpg --edit-key <key_id>`
1. generate a new subkey
1. `key n`
1. `keytocard`
1. repeat for sign/encryption/auth, certification key is the master key only
1. `ssh-add -L`, add to `yubikey-ssh.pub`
1. export public key again

#### age/piv

1. plug in new yubikey, unplug all other yubikeys
1. `age-plugin-yubikey --generate` - outputs `age-yubikey-identity-xxxxxxxx.pub`
1. add new pubkey file to the relevant configs
1. unplug new key, plug in old key
1. `agenix rekey` - may require `AGENIX_REKEY_PRIMARY_IDENTITY=age-yubikey-identity-xxxxxxxx.pub`

### rotation
