From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Trezor LUKS initrd
Date: Mon, 13 May 2019 13:17:44 +0000
Message-ID: <60774.c491818235@nixpkgs.nixlore.dev>
In-Reply-To: <60774@nixpkgs.nixlore.dev>
References: <60774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60774#issuecomment-491818235
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, to latest master, fixed conflict with newest initrd from PR #60372. Also that luksroot will need refactor since it's littlebit messy by that GPG support. For first it makes collision with YubiKey (have same named methods "open by hardware". But that would be for maintainer of `luksroot.nix`. I did trezor support which is not breaking support of both now.
