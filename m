From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update salt to 2016.3.3
Date: Sat, 24 Sep 2016 12:40:03 +0000
Message-ID: <18906.c249362809@nixpkgs.nixlore.dev>
In-Reply-To: <18906@nixpkgs.nixlore.dev>
References: <18906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18906#issuecomment-249362809
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Salt` is an application and I will make a PR to move it to `all-packages.nix`, I did not know about the distinction. `SaltTesting` is a Python library that `Salt` used to depend on, so I believe it is safe to leave in `python-packages.nix`.
