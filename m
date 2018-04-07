From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar 1.0.0 broken in master
Date: Sat, 07 Apr 2018 21:41:41 +0000
Message-ID: <38531.c379501226@nixpkgs.nixlore.dev>
In-Reply-To: <38531@nixpkgs.nixlore.dev>
References: <38531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38531#issuecomment-379501226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR it should work with the `let` declaration. Otherwise you would also need to make `pkgs.taffybar`refer to `pkgs.haskellPackages.taffybar_1`.
