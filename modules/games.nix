{ den, ... }:

{
  den.aspects.games = {
    # TODO the rest of these i can do after os migration
    includes = with den.aspects; [
      anime-games-launcher
      archipelago
      # TODO broken because gtk2 is broken
      # bizhawk
      bottles
      dolphin
      # TODO broken
      # dusklight
      # ed
      # itgmania
      # minecraft
      n64
      # temp commented out, builds take too long
      playdate
      retroarch
      ringracers
      # snek
      steam
      uzdoom
      vita3k
      vr
    ];
  };
}
