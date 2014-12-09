From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changelog for 14.12 release
Date: Tue, 09 Dec 2014 10:00:43 +0000
Message-ID: <5263.c66259080@nixpkgs.nixlore.dev>
In-Reply-To: <5263@nixpkgs.nixlore.dev>
References: <5263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5263#issuecomment-66259080
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- To override the python packages available to a custom python you now use pkgs.pythonFull.buildEnv.override instead of pkgs.pythonFull.override.
