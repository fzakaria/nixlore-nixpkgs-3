From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: fix mingw cross build by disabling patch
Date: Thu, 27 Dec 2012 15:42:53 +0000
Message-ID: <97.c11710478@nixpkgs.nixlore.dev>
In-Reply-To: <97@nixpkgs.nixlore.dev>
References: <97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97#issuecomment-11710478
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch can be disabled for cross-builds only, using crossAttrs. And in any case, the comment shouldn't be left intact.
