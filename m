From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 4.1 -> 4.2
Date: Thu, 28 Jun 2018 02:00:00 +0000
Message-ID: <42696.c400886596@nixpkgs.nixlore.dev>
In-Reply-To: <42696@nixpkgs.nixlore.dev>
References: <42696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42696#issuecomment-400886596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42696&attempt_id=725534a5-9b78-418e-92cf-e562baf06db4)

Attempted: languagetool

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hb9w134446nvgv5cahyy0a4rviy1k476-LanguageTool-4.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hb9w134446nvgv5cahyy0a4rviy1k476-LanguageTool-4.2/bin
patching script interpreter paths in /nix/store/hb9w134446nvgv5cahyy0a4rviy1k476-LanguageTool-4.2
/nix/store/hb9w134446nvgv5cahyy0a4rviy1k476-LanguageTool-4.2/share/testrules.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hb9w134446nvgv5cahyy0a4rviy1k476-LanguageTool-4.2...
/nix/store/hb9w134446nvgv5cahyy0a4rviy1k476-LanguageTool-4.2
```
