From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Sat, 23 Jun 2018 17:37:16 +0000
Message-ID: <42345.c399695950@nixpkgs.nixlore.dev>
In-Reply-To: <42345@nixpkgs.nixlore.dev>
References: <42345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42345#issuecomment-399695950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42345&attempt_id=a408f57b-9596-44c2-8494-1fe552082423)

Attempted: python3Packages.git-annex-adapter

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zxbqqy2h13fwgmk8dns4r69kmmr83xqy-zip-archive-0.3.2.5
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ssc292z3phz326yky2dzr129pf9zcg2h-zip-archive-0.3.2.5-doc
cannot build derivation '/nix/store/40klwmlaga0cv78jiwix9ic23ws4riqk-pandoc-2.1.2.drv': 4 dependencies couldn't be built
building '/nix/store/3l3rxplf34fr5fvxnkvha0d7ig1hvdwy-utillinux-compat-1003.1-2008.drv'...
cannot build derivation '/nix/store/2zabn04m00inivdpxj81cqvwk9hlw8i9-bup-0.29.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r2waz58pi2mjzsv5chnqjfn2jbz3fn5i-git-annex-6.20180529.drv': 35 dependencies couldn't be built
created 10 symlinks in user environment
cannot build derivation '/nix/store/ynbwpy0rghxzmfjz24980cnkk2ajq9nx-python3.6-git-annex-adapter-0.2.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ynbwpy0rghxzmfjz24980cnkk2ajq9nx-python3.6-git-annex-adapter-0.2.0.drv' failed
```
