From: "mixis" <mixis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: 4.5.1 -> 4.5.2
Date: Wed, 09 Dec 2015 14:47:30 +0000
Message-ID: <11173.c163269473@nixpkgs.nixlore.dev>
In-Reply-To: <11173@nixpkgs.nixlore.dev>
References: <11173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11173#issuecomment-163269473
X-GitHub-Login: mixis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 based on yesterdays master, nixos still works. In absence of a type checker I'm never sure if such slight changes in scoping don't break unexpected places. The other changes are trivial version updates, which makes me wonder if nix or its ecosystem already support automating updates for projects that sign their releases.
