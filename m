From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Fri, 20 Jul 2018 07:25:16 +0000
Message-ID: <43828.c406512747@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#issuecomment-406512747
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are of course different sets to consider:
- those sets that offer only new packages (`pythonPackages`, `haskellPackages`, `gnome3`), and not `pkgs`
- those that modify the main package set (`sagePackages`)

Not sure where to put `libsForQt5`.
