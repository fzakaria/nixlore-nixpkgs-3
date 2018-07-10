From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rhdf5: fix installation
Date: Tue, 10 Jul 2018 16:52:42 +0000
Message-ID: <43287.c403892409@nixpkgs.nixlore.dev>
In-Reply-To: <43287@nixpkgs.nixlore.dev>
References: <43287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43287#issuecomment-403892409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43287&attempt_id=e87796af-9138-454b-adf0-b74d28ba498a)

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
patching script interpreter paths in /nix/store/mir34sh2g9z1y1d8z4nmhvjv1yy7ayfl-r-rhdf5-2.25.4
/nix/store/mir34sh2g9z1y1d8z4nmhvjv1yy7ayfl-r-rhdf5-2.25.4/library/rhdf5/downloadHDF5/downloadHDF5.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/mir34sh2g9z1y1d8z4nmhvjv1yy7ayfl-r-rhdf5-2.25.4
```
