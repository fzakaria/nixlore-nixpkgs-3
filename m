From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: 0.3.6 -> 0.3.7, nix-bash-completions: 0.6.1 -> 0.6.2
Date: Thu, 11 Jan 2018 08:23:59 +0000
Message-ID: <33595.c356860496@nixpkgs.nixlore.dev>
In-Reply-To: <33595@nixpkgs.nixlore.dev>
References: <33595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33595#issuecomment-356860496
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor it should work, but will source the script many times on startup. So might be bad for performance, might be better to wait.
