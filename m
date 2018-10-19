From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remmina: no webkit, optional gnome
Date: Fri, 19 Oct 2018 19:34:40 +0000
Message-ID: <48722.c431474960@nixpkgs.nixlore.dev>
In-Reply-To: <48722@nixpkgs.nixlore.dev>
References: <48722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48722#issuecomment-431474960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48722&attempt_id=3bddca74-fdce-4238-8ec5-7d3cf0ce4132)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/bin/remmina-gnome: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/bin/gnome-session-remmina: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32...
Wrapping program /nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/bin/remmina-gnome
Wrapping program /nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/bin/remmina
Wrapping program /nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32/bin/gnome-session-remmina
/nix/store/pnz6hd4a5bqwn6h58dnrphjaya63vkjj-remmina-1.2.32
```
