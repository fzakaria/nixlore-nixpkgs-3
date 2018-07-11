From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: Dont copy sources to $out
Date: Wed, 11 Jul 2018 10:54:18 +0000
Message-ID: <43328.c404128728@nixpkgs.nixlore.dev>
In-Reply-To: <43328@nixpkgs.nixlore.dev>
References: <43328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43328#issuecomment-404128728
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` passes except for a few packages (`gopherclient` and `goa`) which were already broken since before.
