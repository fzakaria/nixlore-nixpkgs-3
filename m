From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Wed, 07 Nov 2018 08:46:02 +0000
Message-ID: <49429.c436548346@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-436548346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49429&attempt_id=267baab8-d7ba-4d4f-b6cf-127b26501523)

Attempted: protozero, libosmium, osmium-tool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1gfpr89wbc7233wym2k9m47cpi9x5il6-osmium-tool-1.9.1
shrinking /nix/store/1gfpr89wbc7233wym2k9m47cpi9x5il6-osmium-tool-1.9.1/bin/osmium
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1gfpr89wbc7233wym2k9m47cpi9x5il6-osmium-tool-1.9.1/bin
patching script interpreter paths in /nix/store/1gfpr89wbc7233wym2k9m47cpi9x5il6-osmium-tool-1.9.1
checking for references to /build in /nix/store/1gfpr89wbc7233wym2k9m47cpi9x5il6-osmium-tool-1.9.1...
/nix/store/cbjjrc38szzsbs7rk09f66ny7m62qaps-protozero-1.6.3
/nix/store/i07549lsfgyih8n253bb5wprbaibcgnh-libosmium-2.14.2
/nix/store/1gfpr89wbc7233wym2k9m47cpi9x5il6-osmium-tool-1.9.1
```
