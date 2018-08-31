From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Fri, 31 Aug 2018 01:54:16 +0000
Message-ID: <43680.c417524803@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-417524803
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋 hi! Thanks for your contribution.

I have checked the PR as best as I could... but lacking the experience and knowledge with `msbuild` I cannot test the changes thoroughly. Could you point me towards a project that needs `msbuild` to build? Hopefully one that you have tested and is working with `msbuild` in nixpkgs?

I have looked online for a "hello world" project for msbuild, not really confident [this one](https://gist.github.com/snaka/1081885/7221318b2fde35380840141607d0b011bc5ca427) strains `msbuild`... I'm saying this because it works without error when removing your fix to `pkgs/development/compilers/mono/generic-cmake.nix`. (I'm validating the fix is *needed*).

* * *

Mono Maintainers, assemble! @thoughtpolice @obadz @vrthra you [are listed](https://github.com/NixOS/nixpkgs/blob/e4950301865adaa5e832fd794c3a1c96e31cba39/pkgs/development/compilers/mono/generic.nix#L94), any one of you could take a peek and either yay or nay?
