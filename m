From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.haven: fix installation
Date: Thu, 12 Jul 2018 09:40:45 +0000
Message-ID: <43408.c404453928@nixpkgs.nixlore.dev>
In-Reply-To: <43408@nixpkgs.nixlore.dev>
References: <43408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43408#issuecomment-404453928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43408&attempt_id=c1507b9e-4263-4ee6-822c-24af2f3ba511)

Attempted: rPackages.haven

Partial log (click to expand)
```
*** installing help indices
*** copying figures
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (haven)
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x7vijyknw29myk1hbjmy6fb71807a3f5-r-haven-1.1.2
/nix/store/x7vijyknw29myk1hbjmy6fb71807a3f5-r-haven-1.1.2
```
