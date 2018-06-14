From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: 2.5.5 -> 2.5.6
Date: Thu, 14 Jun 2018 22:42:10 +0000
Message-ID: <42054.c397460062@nixpkgs.nixlore.dev>
In-Reply-To: <42054@nixpkgs.nixlore.dev>
References: <42054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42054#issuecomment-397460062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42054&attempt_id=eae8222b-e43b-4531-a49c-35509c5a548d)

Attempted: balsa

Partial log (click to expand)
```
Call Stack (most recent call first):
  CMakeLists.txt:13 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-webkitgtk-2.20.3.drv-0/webkitgtk-2.20.3/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-webkitgtk-2.20.3.drv-0/webkitgtk-2.20.3/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/490j3zv9mzc81mb5znwhyyhcl8216qi5-webkitgtk-2.20.3.drv' failed with exit code 1
cannot build derivation '/nix/store/v5078vbq0g402jliirl2prridhmp3v4p-balsa-2.5.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/v5078vbq0g402jliirl2prridhmp3v4p-balsa-2.5.6.drv' failed
```
