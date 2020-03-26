From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ptpython: 2.0.6 -> 3.0.1
Date: Thu, 26 Mar 2020 21:18:32 +0000
Message-ID: <83401.c604692067@nixpkgs.nixlore.dev>
In-Reply-To: <83401@nixpkgs.nixlore.dev>
References: <83401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83401#issuecomment-604692067
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Is that a check that's triggered automatically? Or is there something I can run to evaluate packages that change?

edit: Reading the nixpkgs manual, it looks like I can just run `nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 83401`. Sorry, kinda new at this.
