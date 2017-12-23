From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform_0_10 package can not be built
Date: Sat, 23 Dec 2017 10:49:28 +0000
Message-ID: <31127.c353719679@nixpkgs.nixlore.dev>
In-Reply-To: <31127@nixpkgs.nixlore.dev>
References: <31127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31127#issuecomment-353719679
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Sandboxing enabled: false` - this might be the cause. I can build it by reverting the commit without issues. I'm going to upgrade terraform again, hopefully hydra can just provide a binary cache.
