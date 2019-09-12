From: "hermannschwaerzler" <hermannschwaerzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Thu, 12 Sep 2019 15:51:38 +0000
Message-ID: <30348.c530888919@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-530888919
X-GitHub-Login: hermannschwaerzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not using NixOS but I had the very same problem.
Mine was solved by installing nscd and running it as a service (see https://github.com/systemd/systemd/issues/7074#issuecomment-338384997) - maybe this helps here as well?
