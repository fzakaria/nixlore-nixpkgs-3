From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.0.0-rc4 -> 3.0.0-rc34
Date: Thu, 06 Feb 2020 15:41:49 +0000
Message-ID: <79356.c582965320@nixpkgs.nixlore.dev>
In-Reply-To: <79356@nixpkgs.nixlore.dev>
References: <79356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79356#issuecomment-582965320
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another tiny thing is that `mtail --version` will print:
`mtail version 3.0.0-rc34 git revision invalid:-use-make-to-build go version go1.13.7 go arch amd64 go os linux`

since I only set `Version`. We could also set `Branch` and `Revision`.

https://github.com/google/mtail/blob/7b4270cb6e8b6ed1f2febe48e370cb68d38681f9/cmd/mtail/main.go#L77-L80
