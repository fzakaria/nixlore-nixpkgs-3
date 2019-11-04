From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Mon, 04 Nov 2019 22:03:02 +0000
Message-ID: <68780.c549567926@nixpkgs.nixlore.dev>
In-Reply-To: <68780@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#issuecomment-549567926
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason why the dependencies are propagated is because of the libopenconnect shared library. Is there a recipe to figure out which dep to propagate ?
