From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rails: init at 6.0.1
Date: Sat, 07 Dec 2019 18:50:59 +0000
Message-ID: <74925.c562876554@nixpkgs.nixlore.dev>
In-Reply-To: <74925@nixpkgs.nixlore.dev>
References: <74925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74925#issuecomment-562876554
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I have less knowledge then you. But, as in other packages sets, such as `pythonPackages`, I think a package you create using `bundix` is added to the `rubyPackages_x_x` set by adding it to a `ruby-packages.nix` file - I think it's this one:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/ruby-packages.nix
