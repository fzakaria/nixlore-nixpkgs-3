From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PowerDNS builds broken
Date: Wed, 04 Sep 2019 08:48:35 +0000
Message-ID: <67601.c527806452@nixpkgs.nixlore.dev>
In-Reply-To: <67601@nixpkgs.nixlore.dev>
References: <67601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67601#issuecomment-527806452
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @andir was changing it from `openssl` to `libressl` because some crypto algorithm where not implemented in `openssl`.
