From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: init
Date: Wed, 15 Jan 2020 18:05:50 +0000
Message-ID: <77694.c574781669@nixpkgs.nixlore.dev>
In-Reply-To: <77694@nixpkgs.nixlore.dev>
References: <77694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77694#issuecomment-574781669
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be best to not package an `-rc2` release, but personally I'd rather have it that way than not at all :). Any idea if there is likely a new stable release soon?

I agree in principle but the RC2 fixes some issues that make using the app a big pain to use (https://github.com/marktext/marktext/releases/tag/v0.16.0-rc.2), so I've packaged (and tested) this as the first version that's useful to me.

I'll upgrade it once the non-RC 0.16.0 is out.
