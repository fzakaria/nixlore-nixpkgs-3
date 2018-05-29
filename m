From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtx: 1.8.0 -> 1.9.0
Date: Tue, 29 May 2018 23:46:55 +0000
Message-ID: <41230.c392983723@nixpkgs.nixlore.dev>
In-Reply-To: <41230@nixpkgs.nixlore.dev>
References: <41230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41230#issuecomment-392983723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41230&attempt_id=c6a6c47d-5996-49ea-856d-114a7d03d7e7)

Attempted: wsjtx

Partial log (click to expand)
```
shrinking /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0/bin/message_aggregator
shrinking /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0/bin/udp_daemon
shrinking /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0/bin/wsjtx
gzipping man pages under /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0/bin
patching script interpreter paths in /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0
checking for references to /build in /nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0...
postPatchMkspecs
/nix/store/k6pd6mpd8xbw4v3c5gylckg6hnbfdllb-wsjtx-1.9.0
```
