From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.6.0 -> 2.7.0
Date: Fri, 16 Mar 2018 14:57:21 +0000
Message-ID: <37176.c373739151@nixpkgs.nixlore.dev>
In-Reply-To: <37176@nixpkgs.nixlore.dev>
References: <37176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37176#issuecomment-373739151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37176&attempt_id=14eef450-bbc9-43cf-b5a3-408e61e04211)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/bin/codes_count
shrinking /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/bin/codes_info
shrinking /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/lib/libeccodes_f90.so
shrinking /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/lib/libeccodes.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/lib  /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/bin
patching script interpreter paths in /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0
/nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0...
/nix/store/lbp4yb4jv1xw14qzmkwk9a8w0f56nwrl-eccodes-2.7.0
```
