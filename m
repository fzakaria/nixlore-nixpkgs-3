From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: 0.3.6 -> 0.3.7, nix-bash-completions: 0.6.1 -> 0.6.2
Date: Fri, 12 Jan 2018 18:39:06 +0000
Message-ID: <33595.c357319582@nixpkgs.nixlore.dev>
In-Reply-To: <33595@nixpkgs.nixlore.dev>
References: <33595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33595#issuecomment-357319582
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So..if we backport #32534, f79d6991, and this, things will be good?

(I think you're saying grabbing the commit without #32534 would be rather bad for startup performance, right?)

Is there a reason to wait to do this?

(Needs more testing, breaking change?)
