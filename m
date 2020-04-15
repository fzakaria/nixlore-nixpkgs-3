From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma-desktop/latte-dock Error loading OMI file
Date: Wed, 15 Apr 2020 00:32:46 +0000
Message-ID: <80653.c613748770@nixpkgs.nixlore.dev>
In-Reply-To: <80653@nixpkgs.nixlore.dev>
References: <80653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80653#issuecomment-613748770
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard, I am monumentally stupid and it only occurred to me after posting: my `latte-dock` was installed in my user environment, so `nix-env -u` pulled the latest version which, indeed, works fine. 🙃

Check your user environments, y'all.
