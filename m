From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nvidiaBeta drivers (collision)
Date: Mon, 18 Dec 2017 08:56:39 +0000
Message-ID: <32792.c352363563@nixpkgs.nixlore.dev>
In-Reply-To: <32792@nixpkgs.nixlore.dev>
References: <32792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32792#issuecomment-352363563
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because both `bumblebee.driver` and `services.xserver.videoDrivers` set an `nvidia` driver. I think you should use `bumblebee.driver`.
