From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 4.1 -> 4.2
Date: Thu, 28 Jun 2018 02:00:09 +0000
Message-ID: <42696.c400886618@nixpkgs.nixlore.dev>
In-Reply-To: <42696@nixpkgs.nixlore.dev>
References: <42696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42696#issuecomment-400886618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42696&attempt_id=e5e1e421-d4d3-4e64-b4f7-4d17dca1365e)

Attempted: languagetool

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z6xvvi5i1p9hqh4bdpzpdyavn7lppm3-LanguageTool-4.2/bin
patching script interpreter paths in /nix/store/6z6xvvi5i1p9hqh4bdpzpdyavn7lppm3-LanguageTool-4.2
/nix/store/6z6xvvi5i1p9hqh4bdpzpdyavn7lppm3-LanguageTool-4.2/share/testrules.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/6z6xvvi5i1p9hqh4bdpzpdyavn7lppm3-LanguageTool-4.2
```
