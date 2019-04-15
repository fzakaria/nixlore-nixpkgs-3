From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] hslua-1.0.2 fails to build
Date: Mon, 15 Apr 2019 15:27:50 +0000
Message-ID: <59331.c483299850@nixpkgs.nixlore.dev>
In-Reply-To: <59331@nixpkgs.nixlore.dev>
References: <59331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59331#issuecomment-483299850
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is not with the package provided by nixpkgs, that one builds fine on Hydra: https://hydra.nixos.org/job/nixos/release-18.09/nixpkgs.haskellPackages.hslua.x86_64-linux

This looks like incompatibility between your `hslua` and the version of `lua`. Perhaps you could try tweaking that.
