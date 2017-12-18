From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools needs to be updated
Date: Mon, 18 Dec 2017 00:10:13 +0000
Message-ID: <32782.c352297473@nixpkgs.nixlore.dev>
In-Reply-To: <32782@nixpkgs.nixlore.dev>
References: <32782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32782#issuecomment-352297473
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari is referring to this commit to mesos: https://github.com/NixOS/nixpkgs/commit/80d1eaa01de9d02e73a99aac15b9be1908839c6a

Only x86_64.nix and i686.nix need updates: ARM bootstrap has new enough bash (4.4-p5).

@edolstra, could you update bootstrap tools? Would you like any help?
