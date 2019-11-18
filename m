From: "nikitashalnov" <nikitashalnov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Mon, 18 Nov 2019 10:57:32 +0000
Message-ID: <30348.c554964635@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-554964635
X-GitHub-Login: nikitashalnov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faced with this issue as well, but don't use NixOS (debian instead it). `systemctl restart systemd-logind` helped to resolve this issue
