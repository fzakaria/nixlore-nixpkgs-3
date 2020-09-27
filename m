From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The switch-to-configuration.pl logic is hard to follow and not really documented
Date: Sun, 27 Sep 2020 00:02:28 +0000
Message-ID: <24409.c699562878@nixpkgs.nixlore.dev>
In-Reply-To: <24409@nixpkgs.nixlore.dev>
References: <24409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24409#issuecomment-699562878
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think there is value in having the ability to express changes which require a `reload` and changes that require a `restart`. With `httpd`, for example, if you modify the `extraModules` option this requires a `restart`, and most other changes a `reload` is sufficient.
