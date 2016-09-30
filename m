From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python ecosystem improvements (placeholder issue)
Date: Fri, 30 Sep 2016 06:40:06 +0000
Message-ID: <1819.c250671055@nixpkgs.nixlore.dev>
In-Reply-To: <1819@nixpkgs.nixlore.dev>
References: <1819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1819#issuecomment-250671055
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could keep a default.nix file in the repo, and use src = ./.;  , and
then fetch the repo and import it or use callPackage. However, you will
then import from another derivation, and this is currently not supported on
Hydra.
