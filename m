From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim install fails with missing libluv.so.1
Date: Mon, 02 Mar 2020 20:09:06 +0000
Message-ID: <81206.c593593504@nixpkgs.nixlore.dev>
In-Reply-To: <81206@nixpkgs.nixlore.dev>
References: <81206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81206#issuecomment-593593504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdedetrich the tool exists (nixpkgs-review) but it takes CPU and disk space to run plus some reviewer time (and was not run in this case). 
Also for this specific case, the luarocks update broke in subtle ways the build so I wouldn't call it `brittle`.

It is called unstable for a reason. The good thing about nixpkgs is you can pin neovim to an older version while keeping your system on unstable.
