From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-cli: init at 0.2.0
Date: Thu, 29 Aug 2019 13:30:46 +0000
Message-ID: <67680.c526185981@nixpkgs.nixlore.dev>
In-Reply-To: <67680@nixpkgs.nixlore.dev>
References: <67680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67680#issuecomment-526185981
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this PR :)
> 
> Why are you not using carnix?

Because it doesn't work reliably. `hydra-cli` doesn't even build anymore with updated dependencies. I think `hydra-cli` itself might have to switch away so i prefer to not use it for nixpkgs either.
