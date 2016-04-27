From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for openssl
Date: Wed, 27 Apr 2016 16:54:40 +0000
Message-ID: <15011.c215146787@nixpkgs.nixlore.dev>
In-Reply-To: <15011@nixpkgs.nixlore.dev>
References: <15011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15011#issuecomment-215146787
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks. What should I do in case when I do need several outputs in one derivaiton? Create custom derivation with `lndir`? `siege` package requires .so files and includes, but they are in different outputs of `openssl`
