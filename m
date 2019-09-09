From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano-wallet: 18.0 -> 19.0
Date: Mon, 09 Sep 2019 14:11:42 +0000
Message-ID: <68315.c529494021@nixpkgs.nixlore.dev>
In-Reply-To: <68315@nixpkgs.nixlore.dev>
References: <68315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68315#issuecomment-529494021
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is a qt application entirely, it should use `mkDerivation` which is from qt and it automatically adds `wrapQtAppsHook`. The aforementioned PR #68309 actually has changes to reflect that which I requested there also.
