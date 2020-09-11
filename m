From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Fri, 11 Sep 2020 08:09:58 +0000
Message-ID: <18185.c690945369@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-690945369
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be a good idea to write down all remaining python2 packages. For instance, I would start removing old `2.x.nix` expressions for packages that have python3 support.
