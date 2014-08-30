From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MariaDB on OS X
Date: Sat, 30 Aug 2014 19:45:39 +0000
Message-ID: <2453.c53968537@nixpkgs.nixlore.dev>
In-Reply-To: <2453@nixpkgs.nixlore.dev>
References: <2453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2453#issuecomment-53968537
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I've updated this patch to not remove those files.

I also cleaned up a few things, mostly using builtin `fixDarwinDylibNames` rather than custom script.
