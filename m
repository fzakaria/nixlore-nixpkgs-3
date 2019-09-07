From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak cachix, hnix, hnix-store-remote
Date: Sat, 07 Sep 2019 17:07:48 +0000
Message-ID: <68272.c529126625@nixpkgs.nixlore.dev>
In-Reply-To: <68272@nixpkgs.nixlore.dev>
References: <68272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68272#issuecomment-529126625
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto IIUC generally editing hackage-packages.nix should be avoided https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525522019.
About the build, that is weird, I can build it on Darwin and NixOS. Do you perhaps had overrided nix with `nixUnstable`?
