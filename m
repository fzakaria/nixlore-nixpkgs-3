From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remmina: no webkit, optional gnome
Date: Fri, 19 Oct 2018 19:39:07 +0000
Message-ID: <48722.c431476063@nixpkgs.nixlore.dev>
In-Reply-To: <48722@nixpkgs.nixlore.dev>
References: <48722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48722#issuecomment-431476063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48722&attempt_id=f58c518d-94cf-4344-a853-1291a36b20fe)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32...
Wrapping program /nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/bin/remmina-gnome
Wrapping program /nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/bin/gnome-session-remmina
Wrapping program /nix/store/pqp1ysmhzva2ifry473ca3fc1i394kr0-remmina-1.2.32/bin/remmina
```
