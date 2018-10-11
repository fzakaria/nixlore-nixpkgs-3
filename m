From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eccodes: 2.8.2 -> 2.9.0
Date: Thu, 11 Oct 2018 18:22:18 +0000
Message-ID: <47822.c429066244@nixpkgs.nixlore.dev>
In-Reply-To: <47822@nixpkgs.nixlore.dev>
References: <47822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47822#issuecomment-429066244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47822&attempt_id=cc0a548c-f9f7-44e5-883d-4b596e286aa0)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/bin/codes_count
shrinking /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/bin/codes_info
shrinking /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/lib/libeccodes_f90.so
shrinking /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/lib/libeccodes.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/lib  /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/bin
patching script interpreter paths in /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0
/nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0...
/nix/store/411a6ifx4sbmk94hzagbfjz9zrzazrcl-eccodes-2.9.0
```
