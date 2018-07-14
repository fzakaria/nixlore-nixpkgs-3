From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Sat, 14 Jul 2018 11:08:44 +0000
Message-ID: <43498.c405016159@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405016159
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to fix ~10 references before `nix-build -A cachix` would evaluate :)
