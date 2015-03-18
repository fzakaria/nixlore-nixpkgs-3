From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Wed, 18 Mar 2015 10:18:10 +0000
Message-ID: <3594.c82876849@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-82876849
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked to @rbvermaa and he was able to evaluate on a machine with more ram. Node packages change is just the tip of the iceberg consuming more ram than GC would allow to. I agree we have to solve this in more systematic way - but until that's done we'll have to live with the fact that we can't reach that limit.
