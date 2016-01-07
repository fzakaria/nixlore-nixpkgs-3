From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.5-pip is missing bin/pip
Date: Thu, 07 Jan 2016 09:49:19 +0000
Message-ID: <12190.c169612645@nixpkgs.nixlore.dev>
In-Reply-To: <12190@nixpkgs.nixlore.dev>
References: <12190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12190#issuecomment-169612645
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, this is an ugly bug. Because we use bootstrapped-pip to install pip, it doesn't install scripts.
