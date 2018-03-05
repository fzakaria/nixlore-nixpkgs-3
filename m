From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Mon, 05 Mar 2018 12:41:05 +0000
Message-ID: <30348.c370407089@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-370407089
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd/systemd#2863 was fixed by systemd/systemd#7102. Does that also fix this issue?
