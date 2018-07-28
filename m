From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Sat, 28 Jul 2018 03:27:37 +0000
Message-ID: <40725.c408579309@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-408579309
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no stupid questions! I most often use NixOS or [nix-darwin][1], and don't have much Nix on Linux experience. With that said, you won't be able to use `programs.bash`, unless there exists a system similar to [nix-darwin][1] for Ubuntu. So, in your case, you will need to install `bash-completion`, and I imagine it will pick up the completions installed by `autojump`. Let me know how it goes!

[1]: https://github.com/LnL7/nix-darwin
