From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Elixir 1.6 RC
Date: Thu, 11 Jan 2018 16:07:37 +0000
Message-ID: <33751.r88213289@nixpkgs.nixlore.dev>
In-Reply-To: <33751@nixpkgs.nixlore.dev>
References: <33751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33751#pullrequestreview-88213289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
removed 'rebar'
build flags: SHELL=/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash ERL_COMPILER_OPTIONS=debug_info
dyld: Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/931d0cmv56xvssknp3h4fjx0rwk7ixvc-erlang-19.3.6.4/bin/escript
  Reason: no suitable image found.  Did find:
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
make: *** [Makefile:62: erlang] Abort trap: 6
builder for '/nix/store/vnaw6am6nfg41i11n9pqm77f0h164c2w-elixir-1.6.0-rc.1.drv' failed with exit code 2
error: build of '/nix/store/vnaw6am6nfg41i11n9pqm77f0h164c2w-elixir-1.6.0-rc.1.drv' failed
```
