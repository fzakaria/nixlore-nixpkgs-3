From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] kernelmptcp: 0.91.3 -> 0.92.1
Date: Thu, 02 Nov 2017 22:25:31 +0000
Message-ID: <29226.c341576349@nixpkgs.nixlore.dev>
In-Reply-To: <29226@nixpkgs.nixlore.dev>
References: <29226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29226#issuecomment-341576349
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
> It's very possible that I write some sort of tests for this kernel for my personal usage. I wouldn't mind upstreaming it (or a subset) if there is any intereset for nixos. I could understand that testing a low interest package might be more a burden than anything for the nixos team anyway let me know. I confirm that rebooting with this kernel displayed yes on amiusingmptcp.de .
> If you have any tip regarding kernel testing with nixos, let me know (I haven't checked the 'writing tests' documentation yet though, I guess it resorts to nixops).

Usually, it is best to look at existing tests in nixos/tests :-). I would be glad to test your tests, and help writing them if need be.
