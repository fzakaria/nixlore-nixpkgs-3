From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irqbalance: systemd service config aligned with upstream
Date: Sat, 25 Jan 2020 09:10:06 +0000
Message-ID: <78448.c578390083@nixpkgs.nixlore.dev>
In-Reply-To: <78448@nixpkgs.nixlore.dev>
References: <78448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78448#issuecomment-578390083
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just have a look for other users of `systemd.packages` in `./nixos`. The `wantedBy = [ "multi-user.target" ];` option would be still required for instance.
