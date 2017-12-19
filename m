From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qsynth: 0.4.4 -> 0.5.0
Date: Tue, 19 Dec 2017 17:12:47 +0000
Message-ID: <32836.r84523244@nixpkgs.nixlore.dev>
In-Reply-To: <32836@nixpkgs.nixlore.dev>
References: <32836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32836#pullrequestreview-84523244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
  Debugger stack-trace (gdb) . . . . . . . . . . . .: no

  Install prefix . . . . . . . . . . . . . . . . . .: /nix/store/4x7d9jdlzldxsmrhka4hs3841xbij61h-qsynth-0.5.0

Now type 'make', followed by 'make install' as root.

-- Configuring incomplete, errors occurred!
See also "/build/qsynth-0.5.0/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/mfhc1xsviiwzjj81fzcx3bg571hfkh3p-qsynth-0.5.0.drv' failed with exit code 1
error: build of '/nix/store/mfhc1xsviiwzjj81fzcx3bg571hfkh3p-qsynth-0.5.0.drv' failed
```
