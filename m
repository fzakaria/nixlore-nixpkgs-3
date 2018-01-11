From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: 0.3.6 -> 0.3.7, nix-bash-completions: 0.6.1 -> 0.6.2
Date: Thu, 11 Jan 2018 08:07:22 +0000
Message-ID: <33595.c356857063@nixpkgs.nixlore.dev>
In-Reply-To: <33595@nixpkgs.nixlore.dev>
References: <33595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33595#issuecomment-356857063
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit f79d69113e4231596335c68c934c7404c172ec0e ("nix-bash-completions: lazy load aware install") hasn't yet been backported, but is a dependency of this PR. Is it correct to backport it?
