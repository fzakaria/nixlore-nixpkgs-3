From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.3 -> 0.4.8
Date: Tue, 27 Feb 2018 06:27:49 +0000
Message-ID: <35817.c368761557@nixpkgs.nixlore.dev>
In-Reply-To: <35817@nixpkgs.nixlore.dev>
References: <35817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35817#issuecomment-368761557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35817&attempt_id=fd3ae025-c1de-4673-95bd-af70f0fc57ab)

Partial log (click to expand)
```
shrinking /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/bin/wps2text
shrinking /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/bin/wps2html
shrinking /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/bin/wks2csv
shrinking /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/bin/wks2raw
shrinking /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/bin/wks2text
shrinking /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/lib/libwps-0.4.so.4.0.8
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/lib  /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8/bin 
patching script interpreter paths in /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8
checking for references to /tmp/nix-build-libwps-0.4.8.drv-0 in /nix/store/xi4b6qg78waf3xxlls86paxz1xxfzh9x-libwps-0.4.8...
```
