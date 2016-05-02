From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm2nix: 6.0.0
Date: Mon, 02 May 2016 16:04:22 +0000
Message-ID: <15045.c216277716@nixpkgs.nixlore.dev>
In-Reply-To: <15045@nixpkgs.nixlore.dev>
References: <15045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15045#issuecomment-216277716
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this alternative deterministic package manager for nodejs called ied https://github.com/alexanderGugel/ied that took ideas explicitly from nix, that would be really simple to generate nix expressions from. I would suggest to rather make a simple solution based on ied, as continue to have complex solution as is now. And as far as i looked, it's doable, but of course somebody has to do it.
