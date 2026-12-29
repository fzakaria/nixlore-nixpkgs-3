From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modal: 1.6.2 -> 1.7.1
Date: Tue, 29 Dec 2026 22:26:19 +0000
Message-ID: <607750.c8201899600@nixpkgs.nixlore.dev>
In-Reply-To: <607750@nixpkgs.nixlore.dev>
References: <607750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607750#issuecomment-8201899600
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I have added both optional dependency groups to the Python package definition and included them in the CLI package.

I also dropped the connectrpc fixes after running nixpkgs-review in favor of #607759
