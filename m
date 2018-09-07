From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tar error when building google-chrome-dev
Date: Fri, 07 Sep 2018 19:49:29 +0000
Message-ID: <36904.c419547562@nixpkgs.nixlore.dev>
In-Reply-To: <36904@nixpkgs.nixlore.dev>
References: <36904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36904#issuecomment-419547562
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Previously I was using `build-users-group =`, and after properly setting up the `nixbld` users and using `build-users-group = nixbld`, this package builds fine. (Still, I haven't switched on the sandbox, or using the nix daemon). It's still a mystery why using nix build users alone can solve this problem though.
