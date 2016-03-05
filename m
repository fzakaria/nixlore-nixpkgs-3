From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-containers: add support for creating containers by specifing nixos file
Date: Sat, 05 Mar 2016 15:42:54 +0000
Message-ID: <2385.c192675026@nixpkgs.nixlore.dev>
In-Reply-To: <2385@nixpkgs.nixlore.dev>
References: <2385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2385#issuecomment-192675026
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works, you can do `container.<name>.config =` now. close cc @jagajaga
