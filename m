From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Sat, 01 Jul 2017 09:07:00 +0000
Message-ID: <26951.c312420705@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-312420705
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Being rude was not the intention of my comment there. If one has a relocatable store (+ an overlay), then we could just have an extra nix daemon running on demand without any special permissions. I just was proposing a more general feature, and now especially that you say that the hard part of that has already been done, it seems even more of a good idea to me.
