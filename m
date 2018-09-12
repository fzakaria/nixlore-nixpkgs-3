From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 3.0.4 -> 4.0.4, fix tests
Date: Wed, 12 Sep 2018 23:05:02 +0000
Message-ID: <46585.c420827083@nixpkgs.nixlore.dev>
In-Reply-To: <46585@nixpkgs.nixlore.dev>
References: <46585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46585#issuecomment-420827083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46585&attempt_id=8ad184b3-ea12-4dc6-bf00-fe39376a10ce)

Attempted: mitmproxy

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/lib  /nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/bin
patching script interpreter paths in /nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4
/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/lib/python3.6/site-packages/mitmproxy/contrib/kaitaistruct/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
wrapping `/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/bin/mitmdump'...
wrapping `/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/bin/mitmproxy'...
wrapping `/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/bin/mitmweb'...
wrapping `/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/bin/pathoc'...
wrapping `/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4/bin/pathod'...
/nix/store/61hw0lsikmk639zxjz4z43gx85aqsdrg-python3.6-mitmproxy-4.0.4
```
