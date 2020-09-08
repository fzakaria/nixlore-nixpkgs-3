From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv dns broken when hosts resolv.conf is a symlink
Date: Tue, 08 Sep 2020 15:03:16 +0000
Message-ID: <59086.c688938662@nixpkgs.nixlore.dev>
In-Reply-To: <59086@nixpkgs.nixlore.dev>
References: <59086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59086#issuecomment-688938662
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably resolved by using `buildFHSUserEnvBubblewrap` from #94442, but I no longer have this setup, so can't confirm.
Still I guess if people have issues like this with the new  `bubblewrap` based infrastructure, they can open a new issue.
