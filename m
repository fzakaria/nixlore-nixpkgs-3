From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 20:33:10 +0000
Message-ID: <44847.c412198146@nixpkgs.nixlore.dev>
In-Reply-To: <44847@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#issuecomment-412198146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44847&attempt_id=a5568038-2f32-4308-9b2c-8698e7871f72)

Attempted: gambit-unstable, gerbil-unstable

Partial log (click to expand)
```
 ^~~~~~~~~
kqueue__0.c:8750:12: error: 'NOTE_MACHTIME' undeclared (first use in this function); did you mean 'NOTE_CHILD'?
 ___return (NOTE_MACHTIME);
            ^
kqueue__0.c:8750:1: note: in expansion of macro '___return'
 ___return (NOTE_MACHTIME);
 ^~~~~~~~~
*** ERROR; build failed
builder for '/nix/store/4vmycbc1m85g9y64pi9m7y7n3lwkqwa0-gerbil-unstable-2018-08-09.drv' failed with exit code 1
error: build of '/nix/store/4vmycbc1m85g9y64pi9m7y7n3lwkqwa0-gerbil-unstable-2018-08-09.drv' failed
```
