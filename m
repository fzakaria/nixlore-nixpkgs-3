From: "wirthan" <wirthan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount xfs root partition with kernel 4.19 or later
Date: Mon, 10 Jun 2019 15:35:15 +0000
Message-ID: <59384.c500462169@nixpkgs.nixlore.dev>
In-Reply-To: <59384@nixpkgs.nixlore.dev>
References: <59384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59384#issuecomment-500462169
X-GitHub-Login: wirthan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue still persists and is also observable with kernel 5.1.8 installed using `boot.kernelPackages = pkgs.linuxPackages_latest `.

Any ideas how to investigate that?
