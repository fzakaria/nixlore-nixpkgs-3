From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Interactive `env` for developing Agda packages, and misc cleanup
Date: Sun, 31 May 2015 09:57:20 +0000
Message-ID: <8077.c107151110@nixpkgs.nixlore.dev>
In-Reply-To: <8077@nixpkgs.nixlore.dev>
References: <8077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8077#issuecomment-107151110
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat no regression, just the stdlib package needs updating. When I was testing 2.4.2.3 rc, the state of the matter was that you had to check out a specific branch from the repo. If it's tagged properly now then we can just update the package and it will work.
