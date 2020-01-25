From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irqbalance: systemd service config aligned with upstream
Date: Sat, 25 Jan 2020 08:44:57 +0000
Message-ID: <78448.c578388789@nixpkgs.nixlore.dev>
In-Reply-To: <78448@nixpkgs.nixlore.dev>
References: <78448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78448#issuecomment-578388789
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @snicket2100 would you mind, modifying the package to install the package to `$out/lib/systemd/system` and use the `systemd.packages` so that we use the upstream service directly? You can also use `sed` to fix up the path in the ExecStart line.

@Mic92 Sure, sounds great, thanks for the hint, I'm very new to NixOS so I didn't know that approach. Will fix it as soon as I learn how to do it ;)
