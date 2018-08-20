From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteta: 17.12.3 -> 0.25.2
Date: Mon, 20 Aug 2018 03:33:57 +0000
Message-ID: <45362.c414188429@nixpkgs.nixlore.dev>
In-Reply-To: <45362@nixpkgs.nixlore.dev>
References: <45362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45362#issuecomment-414188429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45362&attempt_id=7e534f6f-3de9-4cca-8c65-211cce387708)

Attempted: okteta

Partial log (click to expand)
```
shrinking /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2/lib/libkasten3controllers.so.0.3.0
shrinking /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2/lib/libkasten3core.so.0.3.0
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2/lib  /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2/bin
patching script interpreter paths in /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2
/nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/63gr5avrv1s2fhrbjv6w7115m47rbqmp-okteta-0.25.2...
postPatchMkspecs
postPatchMkspecs
```
