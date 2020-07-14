From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Tue, 14 Jul 2020 13:14:07 +0000
Message-ID: <54585.c658171898@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-658171898
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating folders alone shouldn't be much of a problem, we could just point `HOME` to a writable tmpdir. If that would solve a problem you're having, feel free to open a PR for that and ping me. (Also wow, that issue's author is giving a horrible impression of the nix community).
