From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura doesn't build if synctexSupport is set
Date: Tue, 30 Jul 2019 17:25:04 +0000
Message-ID: <65553.c516514628@nixpkgs.nixlore.dev>
In-Reply-To: <65553@nixpkgs.nixlore.dev>
References: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553#issuecomment-516514628
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC when you run nix-build -A zathura it will build from <nixpkgs> which may not point to your git checkout. If you want to build expressions from the current directory you need to do

If no path is given nix-build will read `$PWD/default.nix` and If `default.nix` doesn't exist it will fail. So, @rembo10's command is fine.
