From: "fmpwizard" <fmpwizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.12.7 -> 1.12.8, 1.11.12 -> 1.11.13
Date: Wed, 14 Aug 2019 16:08:33 +0000
Message-ID: <66595.c521311826@nixpkgs.nixlore.dev>
In-Reply-To: <66595@nixpkgs.nixlore.dev>
References: <66595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66595#issuecomment-521311826
X-GitHub-Login: fmpwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 and you got that different hash running:

    nix-prefetch-url --unpack https://dl.google.com/go/go1.12.8.src.tar.gz

? 

In case it's a version thing:

```
nix-prefetch-url --version
nix-prefetch-url (Nix) 2.2.2
```
