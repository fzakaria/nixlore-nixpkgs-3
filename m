From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man: can't open the manpath configuration file /etc/man_db.conf
Date: Sun, 31 Jan 2016 21:09:25 +0000
Message-ID: <12097.c177611490@nixpkgs.nixlore.dev>
In-Reply-To: <12097@nixpkgs.nixlore.dev>
References: <12097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12097#issuecomment-177611490
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a side effect of the `NIX_AUTO_INSTALL` environment variable that I recently started using. With `NIX_AUTO_INSTALL=1`, tab-completing "nix configurat..." will auto-install man-db in my user profile, even though I have man in the system profile. Just weird.
