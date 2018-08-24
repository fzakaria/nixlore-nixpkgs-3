From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.31.2 -> 1.2.31.3
Date: Fri, 24 Aug 2018 03:42:25 +0000
Message-ID: <45539.c415642078@nixpkgs.nixlore.dev>
In-Reply-To: <45539@nixpkgs.nixlore.dev>
References: <45539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45539#issuecomment-415642078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45539&attempt_id=230e9e00-bb4c-4bdf-b429-e3ce00e9910d)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3...
Wrapping program /nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/bin/remmina-gnome
Wrapping program /nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/bin/gnome-session-remmina
Wrapping program /nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3/bin/remmina
/nix/store/4s1vh5j39mcfvjkwhpqijadphj4nliy7-remmina-1.2.31.3
```
