From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 14:55:37 +0000
Message-ID: <54417.c456100905@nixpkgs.nixlore.dev>
In-Reply-To: <54417@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#issuecomment-456100905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `disabled` is needed.

Attribute names are the ones in `python-packages.nix`. Package names should adhere to the same name normalization rules (PEP 0503).
