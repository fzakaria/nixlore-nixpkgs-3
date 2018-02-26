From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Mon, 26 Feb 2018 12:02:32 +0000
Message-ID: <35415.c368478886@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368478886
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill long long time ago, when this specific crazy change in `systemd` started affecting NixOS, we did add `KillUserProcesses=no` into `logind.conf` and never removed it. Because the default `systemd` behaviour is indeed hostile to any user who has a chance to install NixOS on their own.
