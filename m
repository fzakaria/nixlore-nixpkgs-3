From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-deluge-1.3.13 does not install
Date: Sun, 30 Jul 2017 00:53:57 +0000
Message-ID: <27757.c318869710@nixpkgs.nixlore.dev>
In-Reply-To: <27757@nixpkgs.nixlore.dev>
References: <27757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27757#issuecomment-318869710
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python36Packages.deluge.name` evals but `python36Packages.deluge.drvPath` throws an error, maybe nix-env should check both
