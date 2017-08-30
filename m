From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thumbor: fix build
Date: Wed, 30 Aug 2017 18:44:36 +0000
Message-ID: <28758.c326082950@nixpkgs.nixlore.dev>
In-Reply-To: <28758@nixpkgs.nixlore.dev>
References: <28758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28758#issuecomment-326082950
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, this appears to be an application instead of a Python library. Therefore, the expression should be moved out of `python-packages.nix`.
