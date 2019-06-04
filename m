From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding pkgconfig as described in manual breaks kernel compilation with make
Date: Tue, 04 Jun 2019 16:48:32 +0000
Message-ID: <59929.c498752983@nixpkgs.nixlore.dev>
In-Reply-To: <59929@nixpkgs.nixlore.dev>
References: <59929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59929#issuecomment-498752983
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it normal for libelf headers to generate these warnings ? isn't that an upstream issue in some way ? I would vote for 2 ("fix libelf headers") since other approaches have their downsides:
- patching libelf's .pc may hide warnings for normal packages
- as I sometimes develop on the kernel, the more we patch its sourcecode, the more annoyed I get (pollutes git status etc.)
