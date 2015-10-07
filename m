From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Propagate man pages to user profile
Date: Wed, 07 Oct 2015 14:18:47 +0000
Message-ID: <10270.c146208394@nixpkgs.nixlore.dev>
In-Reply-To: <10270@nixpkgs.nixlore.dev>
References: <10270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10270#issuecomment-146208394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split man pages and other docs aren't propagated from `systemPackages`, I believe. On the closure-size branch I was fighting with that by c2fff7283. That could be picked to master, if you think it's a good solution.
