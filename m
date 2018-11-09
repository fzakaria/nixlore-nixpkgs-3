From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: 1.3.1 -> 1.3.3
Date: Fri, 09 Nov 2018 21:43:44 +0000
Message-ID: <50070.c437504380@nixpkgs.nixlore.dev>
In-Reply-To: <50070@nixpkgs.nixlore.dev>
References: <50070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50070#issuecomment-437504380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50070&attempt_id=70414d29-4f2e-4b99-9401-9181f58cd60d)

Attempted: kdeconnect

Partial log (click to expand)
```
shrinking /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3/lib/libkdeconnectinterfaces.so.1.3.3
shrinking /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3/bin/kdeconnect-indicator
shrinking /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3/bin/kdeconnect-handler
shrinking /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3/bin/kdeconnect-cli
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3/lib  /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3/bin
patching script interpreter paths in /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3
checking for references to /build in /nix/store/0w545cgi9lbrywhxl661a84aba5jkzvr-kdeconnect-1.3.3...
postPatchMkspecs
postPatchMkspecs
```
