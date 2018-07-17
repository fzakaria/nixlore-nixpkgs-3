From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging: virtglrenderer broken
Date: Tue, 17 Jul 2018 03:58:29 +0000
Message-ID: <43651.c405452217@nixpkgs.nixlore.dev>
In-Reply-To: <43651@nixpkgs.nixlore.dev>
References: <43651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43651#issuecomment-405452217
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe fixed with this: 2bd8e98eba5798ae948335da6db304fe10626904

So if a fix is made on staging-next, should it not be made on staging?
Is there a way to mark staging as being known completely-broken? (is this a state it will be more frequently now?)

(cc https://github.com/NixOS/rfcs/pull/26)

I don't build my system on staging or anything but I do send PR's there often and it's usually in good shape -- certainly at least in terms of packages building.

I'd pick that myself (assuming it fixes at least this bit?) but I'm not sure if that's how this goes.

As staging-next gets fixes, should it just be continuously merged into staging (or at least "as needed")?
