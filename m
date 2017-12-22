From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ELK: 5.6.1 -> 5.6.5 & add ELK 6.1.0
Date: Fri, 22 Dec 2017 16:13:27 +0000
Message-ID: <32822.c353628533@nixpkgs.nixlore.dev>
In-Reply-To: <32822@nixpkgs.nixlore.dev>
References: <32822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32822#issuecomment-353628533
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @srhb, thank you for the review! 

I removed the index level settings from the example and I changed the test names "5" and "6" to "ELK-5" and "ELK-6" which should enable them to be evaluated on Nix 1.12.
