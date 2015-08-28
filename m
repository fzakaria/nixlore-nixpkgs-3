From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: init at 5.5.2
Date: Fri, 28 Aug 2015 22:25:42 +0000
Message-ID: <9499.c135901679@nixpkgs.nixlore.dev>
In-Reply-To: <9499@nixpkgs.nixlore.dev>
References: <9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9499#issuecomment-135901679
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed that `$NIX_GCC` became `$NIX_CC` as well.  Fixed and tested against master.
