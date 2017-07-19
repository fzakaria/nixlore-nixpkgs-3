From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x42-plugins: do not know how to unpack source archive
Date: Wed, 19 Jul 2017 19:40:07 +0000
Message-ID: <20950.c316494521@nixpkgs.nixlore.dev>
In-Reply-To: <20950@nixpkgs.nixlore.dev>
References: <20950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20950#issuecomment-316494521
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought maybe download fails on occasion but If the sha256 sum matches that cannot be the case.
I don't have an explanation for that: If an identical file only works sometimes, it must be something on  NixOS side.

https://github.com/NixOS/nixpkgs/issues/8694 has the same error message for a different package, file-extension being the issue there.
