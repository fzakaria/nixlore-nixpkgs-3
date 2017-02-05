From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: WARNING: File descriptor limit 1024 is too low for production servers. At least 8192 is recommended. Fix with "ulimit -n 8192".
Date: Sun, 05 Feb 2017 03:15:42 +0000
Message-ID: <22454.c277494538@nixpkgs.nixlore.dev>
In-Reply-To: <22454@nixpkgs.nixlore.dev>
References: <22454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22454#issuecomment-277494538
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per `systemd.exec(5)`, this sounds like a job for `LimitNOFILE`.
