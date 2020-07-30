From: "cybercussion" <cybercussion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Thu, 30 Jul 2020 17:35:49 +0000
Message-ID: <44307.c666550075@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-666550075
X-GitHub-Login: cybercussion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Located config in `/etc/systemd/system/teamviewerd.service` on my pi 4, but mine has a PIDFile reference to `/var/run/teamviewer.pid` and my ExecStart was `/opt/teamviewer/tv_bin/teamviewerd -d`
