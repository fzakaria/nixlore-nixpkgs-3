From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine does not finish shutdown using `shutdown`
Date: Wed, 28 Feb 2018 08:25:50 +0000
Message-ID: <34476.c369157881@nixpkgs.nixlore.dev>
In-Reply-To: <34476@nixpkgs.nixlore.dev>
References: <34476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34476#issuecomment-369157881
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #35902 have you tried with ```services.acpid.enable = true;``` ?
