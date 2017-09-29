From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: add perl to bindir
Date: Fri, 29 Sep 2017 08:42:00 +0000
Message-ID: <27592.c333068130@nixpkgs.nixlore.dev>
In-Reply-To: <27592@nixpkgs.nixlore.dev>
References: <27592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27592#issuecomment-333068130
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add `pkgs.perl` to `services.printing.drivers` in the `configuration.nix`.
