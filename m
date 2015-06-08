From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a NixOS module for Prometheus
Date: Mon, 08 Jun 2015 08:16:07 +0000
Message-ID: <8216.c109901645@nixpkgs.nixlore.dev>
In-Reply-To: <8216@nixpkgs.nixlore.dev>
References: <8216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8216#issuecomment-109901645
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Just let people write their own yaml. Remove all those options that are "nullOr", if an option is not mandatory, it's not worth making it a nixos option... rather let people write that directly in yaml or whatever else.

In other words, only add mandatory config as nixos option, don't overengineer it.
