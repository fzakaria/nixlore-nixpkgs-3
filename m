From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidiabl: 0.87 -> 2017-09-26
Date: Thu, 15 Mar 2018 13:12:10 +0000
Message-ID: <37100.c373370735@nixpkgs.nixlore.dev>
In-Reply-To: <37100@nixpkgs.nixlore.dev>
References: <37100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37100#issuecomment-373370735
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stefano-m  Find out your current commit with `nixos-version` (look at the suffix), then clone nixpkgs repository (`git clone https://github.com/NixOS/nixpkgs`), checkout current commit (`git checkout commit_hash`), fetch my changes (`git fetch origin refs/pull/37100/head`) and cherry-pick my patch atop your current commit (`git cherry-pick 085be65ae14491551a0997801e0e802d3aef5510`). Then you can rebuild NixOS with `nixos-rebuild switch -I /path/to/repository`.
