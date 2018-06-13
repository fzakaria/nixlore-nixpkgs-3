From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Wed, 13 Jun 2018 22:54:00 +0000
Message-ID: <41034.c397113416@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-397113416
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is suspicions. When I start dropbox on my machine, it only runs the main script once using python 2.7.11. I noticed that @mnacamura runs dropbox 49.4.69, the version in nixpkgs is 40.4.46.
It might be a problem with the newer version introduced by an auto-update.
