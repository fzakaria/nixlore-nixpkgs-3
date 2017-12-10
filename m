From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Sun, 10 Dec 2017 14:44:45 +0000
Message-ID: <31294.c350553135@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-350553135
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #31835 `iosevka` is built from source which results in `.ttf` files, they provide only `Iosevka`, not `Iosevka Term`. (I'm not sure why not and if they should.) The previous binary package is available as `iosevka-bin`.
