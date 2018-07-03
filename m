From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rhdf5: fix installation
Date: Tue, 03 Jul 2018 12:59:53 +0000
Message-ID: <42879.c402148422@nixpkgs.nixlore.dev>
In-Reply-To: <42879@nixpkgs.nixlore.dev>
References: <42879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42879#issuecomment-402148422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42879&attempt_id=e0d24e5e-60ce-4129-ba5e-b44c2d7d49ce)

Attempted: rPackages.rhdf5

Partial log (click to expand)
```
*** installing help indices
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (rhdf5)
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/krw9lw4qh0si61fmlk9fmn42lj7wdrib-r-rhdf5-2.22.0
/nix/store/krw9lw4qh0si61fmlk9fmn42lj7wdrib-r-rhdf5-2.22.0/library/rhdf5/downloadHDF5/downloadHDF5.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/krw9lw4qh0si61fmlk9fmn42lj7wdrib-r-rhdf5-2.22.0
```
