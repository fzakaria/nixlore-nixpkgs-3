From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl-utils: init at 1.1.20
Date: Sat, 27 Oct 2018 21:31:12 +0000
Message-ID: <49218.c433656715@nixpkgs.nixlore.dev>
In-Reply-To: <49218@nixpkgs.nixlore.dev>
References: <49218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49218#issuecomment-433656715
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if we use pkgs.getent, pkgs.getconf, we wouldn't need to have any conditional in the system path?

I'll split out the networking change.
