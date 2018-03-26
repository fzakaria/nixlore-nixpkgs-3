From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: can't trap signal by name
Date: Mon, 26 Mar 2018 21:19:52 +0000
Message-ID: <37798.c376315429@nixpkgs.nixlore.dev>
In-Reply-To: <37798@nixpkgs.nixlore.dev>
References: <37798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37798#issuecomment-376315429
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with `nixos-unstable`:

* Works: `nix run -f channel:nixos-unstable zsh -c zsh -c "trap 'echo FOO' INT"`
* Doesn't: `nix run -f channel:nixos-18.03 zsh -c zsh -c "trap 'echo FOO' INT"`
