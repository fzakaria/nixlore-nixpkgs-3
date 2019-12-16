From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gym: disable due to missing dependencies
Date: Mon, 16 Dec 2019 20:51:30 +0000
Message-ID: <75749.c566237542@nixpkgs.nixlore.dev>
In-Reply-To: <75749@nixpkgs.nixlore.dev>
References: <75749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75749#issuecomment-566237542
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering, wouldn't be better to just to remove the python broken packages from nixpkgs? python-packages specifically [has grown steadily](https://discourse.nixos.org/t/scaling-the-python-package-set-in-nixpkgs/3749); most of them lack of maintainers, and takes a lot of effort to maintain. cc: @FRidh
