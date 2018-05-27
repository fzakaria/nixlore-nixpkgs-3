From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.39.2 -> 1.40.0-beta
Date: Sun, 27 May 2018 20:04:56 +0000
Message-ID: <41151.c392362340@nixpkgs.nixlore.dev>
In-Reply-To: <41151@nixpkgs.nixlore.dev>
References: <41151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41151#issuecomment-392362340
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is a alpha version we might want to wait for the stable version before merging. But I already created this PR for the PERL_VENDORLIB and PERL_VENDORARCH fix, so that it isn't lost.  

BTW, the problem is already there in older versions, but this variables aren't used.
