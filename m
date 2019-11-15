From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature] Implement programs.fish.enableCompletion
Date: Fri, 15 Nov 2019 12:15:42 +0000
Message-ID: <73264.c554337617@nixpkgs.nixlore.dev>
In-Reply-To: <73264@nixpkgs.nixlore.dev>
References: <73264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73264#issuecomment-554337617
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I guess I want to have better all-around completions for nix shell commands. `fish_update_completions` doesn't work that well, e.g., there's no auto-completion for subcommands and the documentation for the options is poorly extracted.
I think it would be best to extend, improve and package [fish-nix-completions](https://github.com/haslersn/fish-nix-completions). Similarly to bash-nix-completions and zsh-nix-completions.
