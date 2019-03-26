From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Tue, 26 Mar 2019 13:13:41 +0000
Message-ID: <51988.c476625087@nixpkgs.nixlore.dev>
In-Reply-To: <51988@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#issuecomment-476625087
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff I closed it because it wasn't clear to me how to provide a derivation that wasn't specific to a particular setup (ex: vim-lsc vs another client). The derivation that I use lives [here](https://gitlab.com/ceedubs/dotfiles/blob/master/metals/default.nix). Feel free to use it, improve upon it, turn it into a better PR, etc.

Edit: @coreyoconnor's solution described [here](https://github.com/NixOS/nixpkgs/pull/51988#discussion_r243013529) is probably the right approach, but I have never had a very good understanding of overrides and overlays, which is the main reason why I haven't pursued that further.
