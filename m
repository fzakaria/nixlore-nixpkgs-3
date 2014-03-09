From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Sun, 09 Mar 2014 20:56:32 +0000
Message-ID: <1903.c37139046@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37139046
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric, it already works that way :)

On Sun, Mar 9, 2014 at 8:41 PM, Domen Kožar notifications@github.comwrote:

> Putting versions in names won't work. It kills nix ability to handle
> updates. Instead I'd suggest each package has an alias if multiple packages
> need to be supported. For example alias: "django_1_4"
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37136510
> .
