From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: 1.2.0-rcgit.24 -> 1.2.0-rcgit.29
Date: Fri, 08 Jun 2018 23:27:01 +0000
Message-ID: <41549.c395918355@nixpkgs.nixlore.dev>
In-Reply-To: <41549@nixpkgs.nixlore.dev>
References: <41549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41549#issuecomment-395918355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41549&attempt_id=63f60d10-2dcb-416c-a5b5-a9548730aa2e)

Attempted: remmina

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/share/remmina/external_tools/remmina_traceroute.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29...
Wrapping program /nix/store/r7q6y4pd6a1l94clic26j2vgcncyg6s2-remmina-1.2.0-rcgit.29/bin/remmina
```
