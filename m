From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Wed, 21 Nov 2018 21:39:45 +0000
Message-ID: <50747.c440818550@nixpkgs.nixlore.dev>
In-Reply-To: <50747@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#issuecomment-440818550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50747&attempt_id=04f53087-b175-4418-bad3-d701cd3a7211)

Attempted: traverso

Partial log (click to expand)
```
-- Using unsigned short
-- Check if the system is big endian - little endian
CMake Error at CMakeLists.txt:134 (MESSAGE):
  Program pkg-config not found


-- Configuring incomplete, errors occurred!
See also "/build/traverso-0.49.5/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/nlprwvliq9wnlcmbbn74ap57l4g067hj-traverso-0.49.5.drv' failed with exit code 1
error: build of '/nix/store/nlprwvliq9wnlcmbbn74ap57l4g067hj-traverso-0.49.5.drv' failed
```
