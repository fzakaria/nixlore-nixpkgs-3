From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notion missing fonts
Date: Mon, 28 Aug 2017 15:32:09 +0000
Message-ID: <28599.c325387758@nixpkgs.nixlore.dev>
In-Reply-To: <28599@nixpkgs.nixlore.dev>
References: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599#issuecomment-325387758
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Fellow notion user)

When I test notion in Xephyr I use `Xephyr -fp $(xset q | grep "Font Path:" -A1 | tail -n1)`

Btw: if you update, could you replace `busybox` with `which` in the dependencies? (https://github.com/NixOS/nixpkgs/pull/18747)
