From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Mon, 06 Apr 2015 20:17:57 +0000
Message-ID: <5583.c90228122@nixpkgs.nixlore.dev>
In-Reply-To: <5583@nixpkgs.nixlore.dev>
References: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-90228122
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can pick some maintenance bumps into release-14.12, that's be great! I can also try some bisecting on master.

I see in my comment above, https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-70321666, that I said it wasn't deterministic. But since then, it's been consistently broken, as far as I've noticed. I don't know what happened back then.
