From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Fri, 03 Aug 2018 22:22:14 +0000
Message-ID: <43282.c410391226@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410391226
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil thanks a lot for your review! I fixed all of it and solved theproblem with oh-my-zsh packages by adjusting an attr set in the `passthru` value of the corresponding derivation which maps out dirs to oh-my-zsh dirs to build proper packages, but provide information on how to structure the output in an oh-my-zsh environment.
