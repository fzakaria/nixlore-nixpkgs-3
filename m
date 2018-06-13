From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: init at 20180613
Date: Wed, 13 Jun 2018 10:38:30 +0000
Message-ID: <41893.c396893326@nixpkgs.nixlore.dev>
In-Reply-To: <41893@nixpkgs.nixlore.dev>
References: <41893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41893#issuecomment-396893326
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm any idea on why I only had to run `substituteInPlace` on `convert` and not on e.g. `qrencode`?

Also, are there more phases/steps I can disable? `nix-build` fetches `gcc`, `patchelf` and lots of other things, and I'm not sure why.
