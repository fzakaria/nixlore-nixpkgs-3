From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p agda` fails
Date: Mon, 18 Feb 2019 13:39:51 +0000
Message-ID: <55964.c464734817@nixpkgs.nixlore.dev>
In-Reply-To: <55964@nixpkgs.nixlore.dev>
References: <55964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55964#issuecomment-464734817
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `agda` is not a package but a set containing functions like `mkDerivation` to create agda packages. Agda itself is under `haskellPackages.Agda`

I don't think the agda stuff is documented anywhere. I found it confusing too.
