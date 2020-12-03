From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Thu, 03 Dec 2020 22:45:38 +0000
Message-ID: <24374.c738400971@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-738400971
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just implemented an [untested version](https://github.com/NixOS/nixpkgs/compare/master...miallo:nixos-rebuild/switch-generation) and I will try it out tomorrow or so. Be carefull if you use it - it was just done by copying the `--rollback` option and it has been some months since I wrote my last bigger shell script!
