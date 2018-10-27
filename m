From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: clean up
Date: Sat, 27 Oct 2018 13:16:05 +0000
Message-ID: <49254.c433619365@nixpkgs.nixlore.dev>
In-Reply-To: <49254@nixpkgs.nixlore.dev>
References: <49254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49254#issuecomment-433619365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49254&attempt_id=680ade15-d9bd-4bb5-9cb1-ac9cc64454e6)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/bin/.remmina-gnome-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/bin/.gnome-session-remmina-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/remmina_traceroute.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m22g86wvsybfr5cg31wjqzij3ik5s4sd-remmina-19.03pre-git...
```
