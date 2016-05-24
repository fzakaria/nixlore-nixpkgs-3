From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semantically tag CVE patches
Date: Tue, 24 May 2016 15:27:13 +0000
Message-ID: <15660.c221308056@nixpkgs.nixlore.dev>
In-Reply-To: <15660@nixpkgs.nixlore.dev>
References: <15660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15660#issuecomment-221308056
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti but once you lose `.drv` you have no idea what CVEs were applied. And most of the time in real world, you don't keep `.drv` files. It's essential to know that at runtime. Creating empty files should add ~0 overhead and huge gain for accountability.
