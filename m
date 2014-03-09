From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Sun, 09 Mar 2014 19:41:38 +0000
Message-ID: <1903.c37136510@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37136510
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting versions in names won't work. It kills nix ability to handle updates. Instead I'd suggest each package has an alias if multiple packages need to be supported. For example `alias: "django_1_4"`
