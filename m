From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 15:51:15 +0000
Message-ID: <44882.c412283613@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412283613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44882&attempt_id=ea97d416-3c3d-4862-9355-54b197e6e2dc)

Attempted: crawl

The following builds were skipped because they don't evaluate on aarch64-linux: crawl-tiles

Partial log (click to expand)
```
chown 2>/dev/null  /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0/bin/crawl || true
chmod 2>/dev/null  /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0/bin/crawl || true
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0
shrinking /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0/bin/crawl
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0/bin
patching script interpreter paths in /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0
checking for references to /build in /nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0...
/nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0
```
