From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] percona-server56: 5.6.43-84.3 -> 5.6.47-87.0 and add nixos test
Date: Mon, 02 Mar 2020 03:15:57 +0000
Message-ID: <81151.c593199658@nixpkgs.nixlore.dev>
In-Reply-To: <81151@nixpkgs.nixlore.dev>
References: <81151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81151#issuecomment-593199658
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing random review.

I was able to successfully build the package using `nixpkgs-review pr 81151`, and run the provided tests afterwards. I also enabled the `mysql` service with `services.mysql.package = pkgs.percona-server56`, and created a few tables in the `test` database.
