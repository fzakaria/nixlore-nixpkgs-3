From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headphone audio doesn't work anymore
Date: Sat, 24 Mar 2018 18:04:13 +0000
Message-ID: <34460.c375912819@nixpkgs.nixlore.dev>
In-Reply-To: <34460@nixpkgs.nixlore.dev>
References: <34460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34460#issuecomment-375912819
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `boot.kernelPackages = pkgs.linuxPackages_latest;` from my config and rebooted, now I'm working again.
