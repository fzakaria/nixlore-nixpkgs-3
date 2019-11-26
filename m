From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.1.2 -> 7.4.0-exp1 (python 3)
Date: Tue, 26 Nov 2019 08:00:16 +0000
Message-ID: <74195.r322784206@nixpkgs.nixlore.dev>
In-Reply-To: <74195@nixpkgs.nixlore.dev>
References: <74195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74195#pullrequestreview-322784206
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.
The bitcoin feature is new so it's not a regression for it to be broken.
The video playback is a regression, but I think it's worth it to upgrade to python3, I'll look into it after this is merged and try to fix it.

Reviewed-by: xvapx <xvapx@users.noreply.github.com>
