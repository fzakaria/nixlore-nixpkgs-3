From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fondo, notes-up: init
Date: Fri, 22 Feb 2019 18:18:09 +0000
Message-ID: <56172.c466494191@nixpkgs.nixlore.dev>
In-Reply-To: <56172@nixpkgs.nixlore.dev>
References: <56172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56172#issuecomment-466494191
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure `fondo` would only ever be useful in pantheon because of their greeter setup, etc.

But I think for `notes-up` that there's a special build flag that disables contractor support, because outside pantheon you won't have that interface.

So i probably should add a subpackage maybe that has `-Dnoele=1` in `cmakeFlags`.
