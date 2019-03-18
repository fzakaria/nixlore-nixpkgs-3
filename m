From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: update monero to v0.14.0.2
Date: Mon, 18 Mar 2019 00:16:34 +0000
Message-ID: <57247.c473730578@nixpkgs.nixlore.dev>
In-Reply-To: <57247@nixpkgs.nixlore.dev>
References: <57247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57247#issuecomment-473730578
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dunno if this is related but when i upgraded the `monero` version in nixpkgs it did not upgrade monerod until i upgraded the `monero-gui` version too

is it possible that qt version needs to be set/downgraded in two places?
