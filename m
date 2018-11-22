From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 22 Nov 2018 09:21:21 +0000
Message-ID: <50900.c440964865@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-440964865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=cc272d75-ea8b-417c-a8dd-47429bc11413)

Attempted: pythonPackages.drmaa, python3Packages.drmaa

Partial log (click to expand)
```
Successfully installed drmaa-0.7.9
/build/drmaa-0.7.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3z798yypf562bzbpv8imk8jwhs75k5yd-python3.7-drmaa-0.7.9
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z798yypf562bzbpv8imk8jwhs75k5yd-python3.7-drmaa-0.7.9/lib
patching script interpreter paths in /nix/store/3z798yypf562bzbpv8imk8jwhs75k5yd-python3.7-drmaa-0.7.9
checking for references to /build in /nix/store/3z798yypf562bzbpv8imk8jwhs75k5yd-python3.7-drmaa-0.7.9...
/nix/store/av26fka85nqh8pj6ygg2k25j38gd4vhs-python2.7-drmaa-0.7.9
/nix/store/3z798yypf562bzbpv8imk8jwhs75k5yd-python3.7-drmaa-0.7.9
```
