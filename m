From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: 0.3.6 -> 0.3.7, nix-bash-completions: 0.6.1 -> 0.6.2
Date: Fri, 12 Jan 2018 08:07:19 +0000
Message-ID: <33595.c357169930@nixpkgs.nixlore.dev>
In-Reply-To: <33595@nixpkgs.nixlore.dev>
References: <33595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33595#issuecomment-357169930
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in wait for https://github.com/NixOS/nixpkgs/pull/32534 to hit stable (either through backporting or 18.03). Did some timing and backporting https://github.com/NixOS/nixpkgs/commit/f79d69113e4231596335c68c934c7404c172ec0e will increase bash startup time with 0.1s+ in the best case scenario (hot cache), which is far from ideal.
