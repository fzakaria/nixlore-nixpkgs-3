From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Wed, 13 Jun 2018 18:13:49 +0000
Message-ID: <41935.c397034750@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-397034750
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The advantage of something like this is to avoid some of the package-specific hacks we are now using for static flags:

https://github.com/NixOS/nixpkgs/search?p=1&q=outputs+static&unscoped_q=outputs+static
https://github.com/NixOS/nixpkgs/search?q=--enable-static&unscoped_q=--enable-static
