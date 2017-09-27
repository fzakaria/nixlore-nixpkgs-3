From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG without GTK2
Date: Wed, 27 Sep 2017 21:38:27 +0000
Message-ID: <29875.c332663355@nixpkgs.nixlore.dev>
In-Reply-To: <29875@nixpkgs.nixlore.dev>
References: <29875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29875#issuecomment-332663355
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have `environment.noXlibs = true;` for this, this might be good to add to the minimal profile if that is guaranteed to not be pulled in by graphical environments. Feel free to open a PR for this.
