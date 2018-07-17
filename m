From: "whereswaldon" <whereswaldon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.7 fails to build on darwin
Date: Tue, 17 Jul 2018 17:55:17 +0000
Message-ID: <43619.c405670544@nixpkgs.nixlore.dev>
In-Reply-To: <43619@nixpkgs.nixlore.dev>
References: <43619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43619#issuecomment-405670544
X-GitHub-Login: whereswaldon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did have to use the `nixpkgs` namespace, like `nix-env -iA nixpkgs.python3`, but that does install `python3.6`. Thanks!
