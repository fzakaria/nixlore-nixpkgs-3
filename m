From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Tue, 31 Mar 2020 00:01:31 +0000
Message-ID: <83551.c606315195@nixpkgs.nixlore.dev>
In-Reply-To: <83551@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#issuecomment-606315195
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the wiki page _Volume Identifier_ is `strD` type, which only supports `A-Z`, `0-9` and `_` characters.

I guess a regex would work for this. Does it not support the dash?
Edit: it must if I was able to boot and build the iso.
