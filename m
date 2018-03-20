From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-validate: 1.12.3 -> 1.12.4
Date: Tue, 20 Mar 2018 11:54:26 +0000
Message-ID: <37436.c374570697@nixpkgs.nixlore.dev>
In-Reply-To: <37436@nixpkgs.nixlore.dev>
References: <37436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37436#issuecomment-374570697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37436&attempt_id=d32febcf-8b0f-40f0-82e0-a47ab98e1d67)

Attempted: gst_all_1.gst-validate

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q102vvhba6fc92i4nxzc2gqb8nb4b8b2-gst-validate-1.12.4/lib  /nix/store/q102vvhba6fc92i4nxzc2gqb8nb4b8b2-gst-validate-1.12.4/bin
patching script interpreter paths in /nix/store/q102vvhba6fc92i4nxzc2gqb8nb4b8b2-gst-validate-1.12.4
checking for references to /build in /nix/store/q102vvhba6fc92i4nxzc2gqb8nb4b8b2-gst-validate-1.12.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/vl49c6q0bxplq6d1lhq502nq1sg0qa10-gst-validate-1.12.4-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vl49c6q0bxplq6d1lhq502nq1sg0qa10-gst-validate-1.12.4-dev/lib
patching script interpreter paths in /nix/store/vl49c6q0bxplq6d1lhq502nq1sg0qa10-gst-validate-1.12.4-dev
checking for references to /build in /nix/store/vl49c6q0bxplq6d1lhq502nq1sg0qa10-gst-validate-1.12.4-dev...
/nix/store/q102vvhba6fc92i4nxzc2gqb8nb4b8b2-gst-validate-1.12.4
```
