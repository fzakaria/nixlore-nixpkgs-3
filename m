From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Thu, 05 Oct 2017 04:01:53 +0000
Message-ID: <9250.c334352651@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-334352651
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To sum up we have
- https://github.com/rycee/home-manager/
- https://github.com/sheenobu/nix-home
- nixup
I am looking for a solution where I could do   `programs.zsh.shellAliases = [ .. ]` and it would generate it into $ZDOTDIR/.zshrc for instance.
nix-home looks very basic (like a versioned repo) while home-manager and nixup look better suited. I am tempted to go for the home-manager way as it seems easier to contribute (it has own repo with issues/PRs).
