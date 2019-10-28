From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: add infocmp utility
Date: Mon, 28 Oct 2019 17:40:37 +0000
Message-ID: <72135.c547064036@nixpkgs.nixlore.dev>
In-Reply-To: <72135@nixpkgs.nixlore.dev>
References: <72135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72135#issuecomment-547064036
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW it is installed, but in the `dev` output.

What is the `dev` output? I tried looking in the /nix store path but could not find it anywhere.

> I'm not sure offhand why each binary is in each output `toe` is also in `dev`...
> 
> As an aside, if we do poke this derivation please consider updating to latest snapshot O:).

Do you mean updating it to the latest upstream version? I'm wary of doing that because I don't want to risk breaking other things (...I just want `infocmp` to be in my PATH when I install `ncurses`).

> (if unsure please ping me about it )

@Mic92 
> Also this should be rebased to the staging branch.

Which branch is the staging branch? :sweat_smile:
