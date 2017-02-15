From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow supply customized locale package
Date: Wed, 15 Feb 2017 11:16:53 +0000
Message-ID: <22489.c279984394@nixpkgs.nixlore.dev>
In-Reply-To: <22489@nixpkgs.nixlore.dev>
References: <22489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22489#issuecomment-279984394
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case -- https://github.com/avnik/nixos-configs/blob/master/common/i18n.nix#L58 (ancient application in wine, which require ru_RU.CP1251 locale, so I build locales with patches from debian).

I not submit this code as well, because not all locales built this way.
