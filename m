From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tt-rss: remove deprecated usage of PermissionsStartOnly, specify a group to run service as, and fix local pgsql database creation
Date: Thu, 18 Jul 2019 00:40:08 +0000
Message-ID: <64365.c512619793@nixpkgs.nixlore.dev>
In-Reply-To: <64365@nixpkgs.nixlore.dev>
References: <64365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64365#issuecomment-512619793
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edermi If you're on 18.03 there probably isn't a way for you to test this out easily as it is using more than one feature from master... But if you do happen to end up testing this please let us know if it fixes #40437 for you (which I suspect it might).
