From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 10:15:27 +0000
Message-ID: <29301.c329123484@nixpkgs.nixlore.dev>
In-Reply-To: <29301@nixpkgs.nixlore.dev>
References: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301#issuecomment-329123484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two differences still that I could think of:
1. Sandbox. I build with the sandbox on, while I think the sandbox is turned off by default. However, regardless, the `.drv` file should be the same.
2. Nix version. I use 1.12pre and you're likely on the default 1.11. I am not sure whether this impacts `.drv`, but I don't think so otherwise most of our users wouldn't be able to use the binary cache (Hydra runs unstable Nix as well).
