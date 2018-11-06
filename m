From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gucci: init at 0.1.0
Date: Tue, 06 Nov 2018 10:32:04 +0000
Message-ID: <49813.c436206126@nixpkgs.nixlore.dev>
In-Reply-To: <49813@nixpkgs.nixlore.dev>
References: <49813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49813#issuecomment-436206126
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @braydenjw and thank you for contributing to nixpkgs. :smiley: Please take a look at `pkgs/top-level/all-packages.nix` and find a relevant section in which to introduce the `callPackage` call, such that the package is actually exposed as a top-level attribute (I think `### TOOLS` is appropriate).
