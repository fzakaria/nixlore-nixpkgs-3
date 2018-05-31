From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Thu, 31 May 2018 01:36:24 +0000
Message-ID: <41068.c393373637@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-393373637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=56ad6693-2934-49a5-b3fa-8f3a92b0c7d3)

Attempted: boogie, haskellPackages.z3

The following builds were skipped because they don't evaluate on x86_64-darwin: souper, isabelle

Partial log (click to expand)
```
CSC     [xbuild_14] Microsoft.Build.Framework.dll
CSC     [xbuild_14] Microsoft.Build.Utilities.Core.dll
Microsoft.Build.Utilities/TaskLoggingHelper.cs(39,16): warning CS0169: The field 'TaskLoggingHelper.buildEngine' is never used
CSC     [xbuild_14] Microsoft.Build.Engine.dll
building of '/nix/store/s8hfqbljvvcygkig5lw2h3ndxn0va5kv-mono-5.8.0.108.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/krhqq5qdi5m7hlza5a2ym9ykyiv4rkgy-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/315grwby96f778a3bgxpjxailw4iv98f-NUnit-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dw187dm5vgr43zpzc149bvrbzr53abr1-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x8ydnnzsyc3psd93bgnxcwaga5dr1n75-Boogie-unstable-2018-05-28.drv': 4 dependencies couldn't be built
error: build of '/nix/store/x8ydnnzsyc3psd93bgnxcwaga5dr1n75-Boogie-unstable-2018-05-28.drv' failed
```
