From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callPackage_i686 is counter-intuitive with parameter overrides
Date: Sat, 08 Aug 2015 22:47:09 +0000
Message-ID: <9170.c129059501@nixpkgs.nixlore.dev>
In-Reply-To: <9170@nixpkgs.nixlore.dev>
References: <9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9170#issuecomment-129059501
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function could pass the 32-bit package set as an argument to another function that returns the override -- like `ghcWithPackages` does.
