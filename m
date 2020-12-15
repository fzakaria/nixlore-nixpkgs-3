From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-existent dir inserted in PATH from /etc/profile
Date: Tue, 15 Dec 2020 15:08:58 +0000
Message-ID: <37912.c745353682@nixpkgs.nixlore.dev>
In-Reply-To: <37912@nixpkgs.nixlore.dev>
References: <37912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37912#issuecomment-745353682
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upfront: I don't use nixos anymore.

> Solved! You need to add `environment.homeBinInPath = true;` to configuration.nix, et voila!

That may fix it, but I think it should be fixed in the distribution and not individually by every user.
