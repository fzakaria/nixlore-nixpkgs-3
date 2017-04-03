From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Mon, 03 Apr 2017 17:13:17 +0000
Message-ID: <23819.c291209608@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-291209608
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thomas Tuegel <notifications@github.com> writes:

> Could you please pastebin the full before and after? The diff is missing important context.

older http://lpaste.net/3572072777655517184
newer http://lpaste.net/4231525084235300864

> @oxij Using `unifont:size=12:antialias=false:hinting=false` fixes the
> problem for me, could you confirm that it works for you?

It does! Thanks!

> If this solves the problem for you, I will add a rule to our Fontconfig settings for Unifont.

Feels a bit ad-hocish, but better than nothing, I guess.
