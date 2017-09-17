From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skanlite: init at 2.0.1
Date: Sun, 17 Sep 2017 03:32:04 +0000
Message-ID: <29060.c330013728@nixpkgs.nixlore.dev>
In-Reply-To: <29060@nixpkgs.nixlore.dev>
References: <29060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29060#issuecomment-330013728
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried rebuilding this from scratch and it works fine for me, I'm not getting the issue @silverhook described. I'm back home with my scanner and the built binary works great (with a `hardware.sane = { enable = true; extraBackends = with pkgs; [ hplip ]; };` in my config).

As far as I can tell it's ready to merge.
