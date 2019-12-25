From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.11.8 -> 0.12.0
Date: Wed, 25 Dec 2019 23:34:32 +0000
Message-ID: <76309.c568938057@nixpkgs.nixlore.dev>
In-Reply-To: <76309@nixpkgs.nixlore.dev>
References: <76309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76309#issuecomment-568938057
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used this a bunch and it works. Make sure to run with `sudo`. 
```
gnunet-arm -s
gnunet-core
```
