From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: Add centos mirror
Date: Tue, 13 Aug 2019 21:01:42 +0000
Message-ID: <66537.c521007645@nixpkgs.nixlore.dev>
In-Reply-To: <66537@nixpkgs.nixlore.dev>
References: <66537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66537#issuecomment-521007645
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of the mirrors suffer from the same problem: Deprecated versions will just be replaced with directories containing the readme pointing to vault.centos.org:
> http://ftp.ussg.iu.edu/linux/centos/7.3.1611/

Yes, I think this is a very standard strategy: most mirrors provide only current versions which are also most popular. Fewer mirrors will have enough resources to also mirror all of the releases.

Nice catch with centos-{6,7}/ to centos/, indeed.
