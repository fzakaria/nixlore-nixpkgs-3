From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vala: 0.34.17 -> 0.34.18, 0.36.13 -> 0.36.15, 0.38.9 -> 0.38.10, 0.40.6 -> 0.40.9
Date: Wed, 29 Aug 2018 11:15:28 +0000
Message-ID: <45743.c416916334@nixpkgs.nixlore.dev>
In-Reply-To: <45743@nixpkgs.nixlore.dev>
References: <45743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45743#issuecomment-416916334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45743&attempt_id=73b8d88e-de88-47b9-b0f4-4cf6b08eb04b)

Attempted: vala_0_34, vala_0_36, vala_0_38

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/cf1gyid8a3bynd6s6iz3rs9qhpdnmxqc-vala-0.38.10
/nix/store/cf1gyid8a3bynd6s6iz3rs9qhpdnmxqc-vala-0.38.10/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cf1gyid8a3bynd6s6iz3rs9qhpdnmxqc-vala-0.38.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/cbc3v5ffzgbp45kxml7fsn5kqaw3i321-vala-0.38.10-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cbc3v5ffzgbp45kxml7fsn5kqaw3i321-vala-0.38.10-devdoc
checking for references to /build in /nix/store/cbc3v5ffzgbp45kxml7fsn5kqaw3i321-vala-0.38.10-devdoc...
/nix/store/9jd261x8mcbcizz97im0wz3p6mblkr86-vala-0.34.18
/nix/store/3s9df503fcfzgl3vy0f3b7wi1m4cb65v-vala-0.36.15
/nix/store/cf1gyid8a3bynd6s6iz3rs9qhpdnmxqc-vala-0.38.10
```
