From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: mark as insecure; fixes #77503 (kinda)
Date: Mon, 24 Feb 2020 22:13:10 +0000
Message-ID: <80746.c590575506@nixpkgs.nixlore.dev>
In-Reply-To: <80746@nixpkgs.nixlore.dev>
References: <80746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80746#issuecomment-590575506
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is probably worth noting that we can't merge this while `qemu` does have a dependency on openssl 1.0.2 or all our tests fail :-)

https://github.com/NixOS/nixpkgs/pull/80986 should fix it.
