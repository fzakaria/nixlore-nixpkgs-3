From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdrift: fix build, allow parallel building
Date: Tue, 26 Dec 2017 20:20:28 +0000
Message-ID: <33070.r85587549@nixpkgs.nixlore.dev>
In-Reply-To: <33070@nixpkgs.nixlore.dev>
References: <33070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33070#pullrequestreview-85587549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/test/test1.jpk
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/test/testgoal.txt
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/test/oggtest.ogg
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/test/11k_u8_c1.wav
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/test/44k_s16_c2.wav
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/music
A    /nix/store/ix6drz1y9pq1f6kl98nrmfsg7l5lrk9i-vdrift-data-r1386/SConscript.no_data
Exported revision 1386.
cannot build derivation '/nix/store/m9c8aljysd1kz3njp0nxdy8h4kz8bhaw-vdrift-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m9c8aljysd1kz3njp0nxdy8h4kz8bhaw-vdrift-git.drv' failed
```
