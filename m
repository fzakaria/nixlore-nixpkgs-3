From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Tue, 18 Jun 2013 07:21:46 +0000
Message-ID: <627.c19595062@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19595062
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I make the package name depend upon kerberos installation or not?

I would prefer the patch to use `appendToName` at the location of the override, i.e. in all-packages.nix.

Also, the new openssh attribute that you added should be marked `lowPri`.
