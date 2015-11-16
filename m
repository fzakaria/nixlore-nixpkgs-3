From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webfs: init at 1.21
Date: Mon, 16 Nov 2015 10:01:46 +0000
Message-ID: <11034.c156976141@nixpkgs.nixlore.dev>
In-Reply-To: <11034@nixpkgs.nixlore.dev>
References: <11034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11034#issuecomment-156976141
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Travis complains "install: cannot create regular file '/usr/local/bin/webfsd': Permission denied", have you tried building with chroot enabled for nix? Maybe that helps to reproduce the issue.
