From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: add up/down scripts for xl2tpd
Date: Mon, 25 Jul 2016 20:31:56 +0000
Message-ID: <17037.c235075376@nixpkgs.nixlore.dev>
In-Reply-To: <17037@nixpkgs.nixlore.dev>
References: <17037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17037#issuecomment-235075376
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@igsha, could you explain what your addition to `libredirect` is fixing? Did you get `pppd` errors without it and if so which errors?

Also why did you need to add the `killall pppd`? Did you find lingering `pppd` processes? I'm concerned that this could kill `pppd`s that don't belong to `xl2tp`
