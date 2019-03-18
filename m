From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Mon, 18 Mar 2019 10:43:07 +0000
Message-ID: <57842.c473858848@nixpkgs.nixlore.dev>
In-Reply-To: <57842@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#issuecomment-473858848
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh! Ha, well this is because I forgot to upstream porting `lab` over to the new `buildGoModule` goodness. Which apparently has different behavior re:outputs?

Hmm, I wasn't aware of `buildGoModule` (so many happenings in nixpkgs) but I'm presently surprised :smile: 

@kalbasit Any reason why the outputs for `buildGoModule` are firstly `out` wherein `buildGoPackage` it was `bin`?
