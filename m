From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Additions to the Idris platform
Date: Wed, 25 May 2016 20:17:36 +0000
Message-ID: <15706.c221694147@nixpkgs.nixlore.dev>
In-Reply-To: <15706@nixpkgs.nixlore.dev>
References: <15706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15706#issuecomment-221694147
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed the overrides bit, so it doesn't prevent customization.

As for the discoverability, it's because I am accustomed to the top-level file. There is the list of every derivation in one place, alongside interesting option arguments. And it makes one file to grep. However, after some thoughts, I think your solution is better. One major caveat of the top-level file is that it can become _huge_.
