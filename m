From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: fix for darwin
Date: Wed, 01 Mar 2017 20:26:40 +0000
Message-ID: <23294.c283459473@nixpkgs.nixlore.dev>
In-Reply-To: <23294@nixpkgs.nixlore.dev>
References: <23294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23294#issuecomment-283459473
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7, thanks for introducing me to `fixDarwinDylibNames`! It worked like a charm.

I've rebased and force pushed. The diff is nice and small now, too. :smile:
>  1 file changed, 3 insertions(+), 2 deletions(-)
