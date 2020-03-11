From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Wed, 11 Mar 2020 00:03:17 +0000
Message-ID: <82291.c597378285@nixpkgs.nixlore.dev>
In-Reply-To: <82291@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#issuecomment-597378285
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer per https://discourse.nixos.org/t/adopting-a-new-pkg/6178/2
> 
> It was suggested that I add myself as a maintainer. I assumed this meant my github username. Apparently this didn't get by tests. Did it mean that I needed to add my name to `stdenv.lib.maintainers` as well?
> 

yes, you need to add yourself to the maintainers list, please take a look at https://github.com/NixOS/nixpkgs/pull/81835 for how to do that commit
