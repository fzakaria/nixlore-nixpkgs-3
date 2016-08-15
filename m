From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: error when local url is a string
Date: Mon, 15 Aug 2016 10:59:40 +0000
Message-ID: <17747.c239777519@nixpkgs.nixlore.dev>
In-Reply-To: <17747@nixpkgs.nixlore.dev>
References: <17747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17747#issuecomment-239777519
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It indeed only fails with the sandbox turned on.

Should it not try to determine first whether it is a local or remote url, and in case of the former use `toPath`?
