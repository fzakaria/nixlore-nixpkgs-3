From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "atom" package changed as "atom-beta" automatically
Date: Sat, 07 Oct 2017 19:11:34 +0000
Message-ID: <30198.c334959197@nixpkgs.nixlore.dev>
In-Reply-To: <30198@nixpkgs.nixlore.dev>
References: <30198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30198#issuecomment-334959197
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. That's because the name part of the name is incorrect in the Nix expression. It should reflect that it is a beta. With the current name, `nix-env` can't distinguish between `atom` and `atomBeta`.
cc @NeQuissimus
