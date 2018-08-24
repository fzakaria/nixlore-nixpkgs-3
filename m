From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.31.2 -> 1.2.31.3
Date: Fri, 24 Aug 2018 03:40:57 +0000
Message-ID: <45539.c415641886@nixpkgs.nixlore.dev>
In-Reply-To: <45539@nixpkgs.nixlore.dev>
References: <45539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45539#issuecomment-415641886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45539&attempt_id=0755e156-e868-4911-8452-6b966fe4536a)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/share/remmina/external_tools/remmina_traceroute.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3...
Wrapping program /nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/bin/gnome-session-remmina
Wrapping program /nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/bin/remmina
Wrapping program /nix/store/phfk1vby88w60512rh3d56hbmmf9n7li-remmina-1.2.31.3/bin/remmina-gnome
```
