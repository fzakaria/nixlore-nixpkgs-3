From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 0.22.2 -> 0.23.0
Date: Fri, 20 Apr 2018 14:58:22 +0000
Message-ID: <38744.c383123807@nixpkgs.nixlore.dev>
In-Reply-To: <38744@nixpkgs.nixlore.dev>
References: <38744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38744#issuecomment-383123807
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks simp_le:
@GrahamcOfBorg build simp_le
We should probably apply https://github.com/zenhack/simp_le/commit/2c8cee2d12c1d224a8755b051bdd91f89c5f96cc as a patch.
