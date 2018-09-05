From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setxkbmap: broken zsh completion
Date: Wed, 05 Sep 2018 21:14:19 +0000
Message-ID: <46025.c418883745@nixpkgs.nixlore.dev>
In-Reply-To: <46025@nixpkgs.nixlore.dev>
References: <46025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46025#issuecomment-418883745
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just managed to get it working by adding `substituteInPlace` to the `postInstall` hook of the ZSH package locally. I'm not sure though if it's the best solution. Let me think if there's something better to do, otherwise I'd file a patch :)
