From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Explicit version attributes
Date: Mon, 08 Jun 2015 10:26:33 +0000
Message-ID: <8214.c109943924@nixpkgs.nixlore.dev>
In-Reply-To: <8214@nixpkgs.nixlore.dev>
References: <8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8214#issuecomment-109943924
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `nix-env` can see derivation attributes just fine, except when you install a package via `nix-env -i /nix/store/...`.
