From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Check config syntax validity with `nginx -t` in preStart
Date: Thu, 06 Apr 2017 19:52:31 +0000
Message-ID: <24664.c292295508@nixpkgs.nixlore.dev>
In-Reply-To: <24664@nixpkgs.nixlore.dev>
References: <24664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24664#issuecomment-292295508
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There have been many attempts at getting this right (see closed PRs), you can find the latest at #24476

@domenkozar I am confused, this issue is not about reloading without restarting. This issue is about making sure that starting with invalid config file fails before systemd counts the service as running.
