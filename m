From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.31.3 -> 1.2.31.4
Date: Thu, 06 Sep 2018 19:57:58 +0000
Message-ID: <46195.c419221622@nixpkgs.nixlore.dev>
In-Reply-To: <46195@nixpkgs.nixlore.dev>
References: <46195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46195#issuecomment-419221622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46195&attempt_id=71b3f44f-2dc1-4064-af87-bd9281b6ef5d)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4...
Wrapping program /nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/bin/remmina-gnome
Wrapping program /nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/bin/gnome-session-remmina
Wrapping program /nix/store/fbr502ak7mb2h0kr6id71cq155jdhpg6-remmina-1.2.31.4/bin/remmina
```
