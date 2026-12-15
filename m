From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmcli-hotspot: init at 0.1.4
Date: Tue, 15 Dec 2026 22:34:02 +0000
Message-ID: <602957.c7752084104@nixpkgs.nixlore.dev>
In-Reply-To: <602957@nixpkgs.nixlore.dev>
References: <602957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602957#issuecomment-7752084104
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@varchargvg Per the Nixpkgs inclusion guidelines in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):

> Many upstream developers submit their own projects for inclusion in Nixpkgs. While these PRs are welcomed, this is often a sign that the package doesn't yet meet the userbase requirements. Consider waiting for another user of your project to submit it instead.

Because the project was just created yesterday and doesn't have a real userbase yet, it is too early for inclusion in nixpkgs.
Since your repo already provides the package as output of a flake, users can already easily run and install it.

I'm closing this for now, but you are welcome to open a new PR once the project has matured and gained adoption by other users ^^
