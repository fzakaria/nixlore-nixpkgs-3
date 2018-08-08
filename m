From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.30.1 -> 1.2.31.2
Date: Wed, 08 Aug 2018 09:27:11 +0000
Message-ID: <44694.c411344827@nixpkgs.nixlore.dev>
In-Reply-To: <44694@nixpkgs.nixlore.dev>
References: <44694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44694#issuecomment-411344827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44694&attempt_id=c675a970-ef50-4940-a3e0-55618c15693b)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/bin/remmina-gnome: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/bin/gnome-session-remmina: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2...
Wrapping program /nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/bin/remmina-gnome
Wrapping program /nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/bin/remmina
Wrapping program /nix/store/day9bcmapfi1vy1hvic2jlbxfq77crx7-remmina-1.2.31.2/bin/gnome-session-remmina
```
