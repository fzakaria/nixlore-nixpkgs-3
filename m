From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg and libgcrypt updates (for CVE-2016-6316)
Date: Thu, 18 Aug 2016 09:59:59 +0000
Message-ID: <17812.c240679007@nixpkgs.nixlore.dev>
In-Reply-To: <17812@nixpkgs.nixlore.dev>
References: <17812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17812#issuecomment-240679007
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnupg team got the CVE number wrong in their release announcement. The commit message us then erroneous, but I do not think this is a big deal: https://twitter.com/gnupg/status/765956493720055808

I am fixing it for the releade-16.03 backport
