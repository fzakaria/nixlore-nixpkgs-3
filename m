From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken perl packages
Date: Tue, 03 Sep 2013 10:04:21 +0000
Message-ID: <906.c23701602@nixpkgs.nixlore.dev>
In-Reply-To: <906@nixpkgs.nixlore.dev>
References: <906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/906#issuecomment-23701602
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used YAML-Tiny-1.53 instead of the latest YAML-Tiny-1.54 because 1.54 switched to distzilla and removed `Makefile.PL`.  The default perl builder (?) aborts after it fails to find a `Makefile.PL`.
