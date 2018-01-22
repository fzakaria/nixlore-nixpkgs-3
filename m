From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cataclysm-dda{,-git}: build on Darwin
Date: Mon, 22 Jan 2018 22:34:06 +0000
Message-ID: <34107.r90651147@nixpkgs.nixlore.dev>
In-Reply-To: <34107@nixpkgs.nixlore.dev>
References: <34107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34107#pullrequestreview-90651147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
In file included from src/map.h:18:
src/npc.h:658:15: warning: 'add_memorial_log' overrides a member function but is not marked 'override' [-Winconsistent-missing-override]
 virtual void add_memorial_log(const char*, const char*, ...) {};
              ^
src/player.h:948:14: note: overridden virtual function is here
        void add_memorial_log(const char *male_msg, const char *female_msg, ...);
             ^
building of '/nix/store/g4n7hl7dsj83cnz5fn0kd6bdzh2w73hr-cataclysm-dda-0.C.drv' timed out after 1800 seconds
building of '/nix/store/p2cnbynlsvnirkg6yp0aq0ar332liblk-cataclysm-dda-git-2017-12-09.drv' timed out after 1800 seconds
error: build of '/nix/store/g4n7hl7dsj83cnz5fn0kd6bdzh2w73hr-cataclysm-dda-0.C.drv', '/nix/store/p2cnbynlsvnirkg6yp0aq0ar332liblk-cataclysm-dda-git-2017-12-09.drv' failed
```
