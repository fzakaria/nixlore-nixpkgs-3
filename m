From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Tue, 06 Mar 2018 15:38:56 +0000
Message-ID: <30429.c370822641@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-370822641
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After an advice on gpg-users mailing list I gave up on building a separate package/wheel and just used the gpgme make install. I haven't tested the gpg part of alot (never used before) but reading mail works. It seems the manpage disappeared when upgrading to 0.7 but I don't have the time to look into it right now so I mark this rfc/rdy.
