From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.ipv6.x86_64-linux fails blocking nixos channels
Date: Wed, 01 Jan 2020 18:06:49 +0000
Message-ID: <76710.c570071970@nixpkgs.nixlore.dev>
In-Reply-To: <76710@nixpkgs.nixlore.dev>
References: <76710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76710#issuecomment-570071970
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says the first bad commit is 0bc45ecba1391878dc6f3f2560caceb669d147e6 “dhcpcd: 8.1.2 -> 8.1.4” (#76224).
