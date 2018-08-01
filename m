From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: fix path to mobile broadband provider file
Date: Wed, 01 Aug 2018 12:26:35 +0000
Message-ID: <44302.c409557131@nixpkgs.nixlore.dev>
In-Reply-To: <44302@nixpkgs.nixlore.dev>
References: <44302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44302#issuecomment-409557131
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, this has bitten me in the rear multiple times. Maybe `substituteAll` should print a warning when a variable that is not a valid bash variable is passed.
