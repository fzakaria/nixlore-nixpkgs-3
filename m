From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kati: init at 2dde61
Date: Sun, 28 May 2017 16:16:37 +0000
Message-ID: <26168.c304524442@nixpkgs.nixlore.dev>
In-Reply-To: <26168@nixpkgs.nixlore.dev>
References: <26168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26168#issuecomment-304524442
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa: The `ckati` binary built by the C++ build doesn't support generating `ninja` files from `Makefile`s like the `kati` executable does.  In fact, as far as I can tell it isn't complete yet because it doesn't take any options and just serves as a very basic `make` replacement

@FRidh: Thanks!  That fixed it
