From: "paluh" <paluh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript fail to build on darwin
Date: Tue, 18 Sep 2018 07:05:16 +0000
Message-ID: <42833.c422279138@nixpkgs.nixlore.dev>
In-Reply-To: <42833@nixpkgs.nixlore.dev>
References: <42833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42833#issuecomment-422279138
X-GitHub-Login: paluh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aij It seems that this is the PS issue in case of compilation against newer GHC / stack which was fixed on the master: https://github.com/purescript/purescript/pull/3372

I'm able to compile master branch of PS using nixos-18.09 channel, but it requires also custom `stack.yaml` which I can provide (altogheter with ugly `shell.nix` "script" really) if anybody is interested. I'm just not sure if this is the best way to approach the problem ;-)
