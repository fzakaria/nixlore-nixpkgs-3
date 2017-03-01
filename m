From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package rustup or update rustc-nightly more often
Date: Wed, 01 Mar 2017 09:37:51 +0000
Message-ID: <23291.c283291385@nixpkgs.nixlore.dev>
In-Reply-To: <23291@nixpkgs.nixlore.dev>
References: <23291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23291#issuecomment-283291385
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustup` doesn't work as the downloaded binaries need to be patched. I started adding this functionality to rustup some time ago but never got around finishing it. Can't be done with a simple wrapper as `rustup` calls into the downloaded binaries to check their versions etc. before exiting.
