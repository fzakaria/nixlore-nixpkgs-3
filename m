From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Sun, 15 Mar 2015 20:04:39 +0000
Message-ID: <3594.c81219082@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-81219082
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can evaluate master with reverting b2fdcf801ce08bf0c44e63bafe8ae2c720704da7, without that it gets killed by OOM (8GB of ram).

@offlinehacker I'm reverting the commit if you don't find a reasonable argument/solution in a day. We haven't updated unstable channel in 17 days and nixpkgs in 40 days. This is slowing down development of NixOS project quite a bit.
