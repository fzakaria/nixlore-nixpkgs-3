From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Theano-cuda: init at 0.8.2
Date: Sun, 19 Jun 2016 23:29:10 +0000
Message-ID: <16334.c227026962@nixpkgs.nixlore.dev>
In-Reply-To: <16334@nixpkgs.nixlore.dev>
References: <16334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16334#issuecomment-227026962
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's use `nix-prefetch-url` to register the cuDNN library in the nix store. I have switched the versions of `numpy` and `scipy` to the default selections and squashed the commits.
