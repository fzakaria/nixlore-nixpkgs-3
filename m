From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Fri, 12 Aug 2016 03:35:28 +0000
Message-ID: <14472.c239353776@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-239353776
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, `man -K` is a fair substitute for `apropos` / `man -k`, and since it does a brute-force search, it works even in the absence of the index / DB under discussion here.  On my SSD-based system it's actually pretty speedy, too.
