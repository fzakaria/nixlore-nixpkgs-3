From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: don't install desktop file on darwin
Date: Tue, 16 Jan 2018 09:09:00 +0000
Message-ID: <33925.r89023455@nixpkgs.nixlore.dev>
In-Reply-To: <33925@nixpkgs.nixlore.dev>
References: <33925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33925#pullrequestreview-89023455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
	/build/source/src/nvim/generators/gen_declarations.lua:232: in main chunk
	[C]: at 0x004052e0
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:235: src/nvim/auto/eval/encode.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2451: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  0%] Built target tty-test
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/i10zh993slykfgyl2zanw3phli4mk01l-neovim-unwrapped-0.2.1.drv' failed with exit code 2
cannot build derivation '/nix/store/4can9i4krk7qvv0bk33f820cpwr24b9k-neovim.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4can9i4krk7qvv0bk33f820cpwr24b9k-neovim.drv' failed
```
