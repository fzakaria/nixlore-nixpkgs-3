From: "RobinKD" <RobinKD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Important) ib-tws: out of date
Date: Wed, 30 Apr 2025 12:33:54 +0000
Message-ID: <40784.c2841830199@nixpkgs.nixlore.dev>
In-Reply-To: <40784@nixpkgs.nixlore.dev>
References: <40784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40784#issuecomment-2841830199
X-GitHub-Login: RobinKD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this [flake](https://git.sr.ht/~rhizomic/tws/tree) be used to repair the packages?

I managed to get my own package (used in my config, you can see it [here](https://github.com/RobinKD/dotfiles/blob/main/pkgs/ib-tws/default.nix)) mostly working using this flake, as well as [clefru's NUR package](https://github.com/clefru/nur-packages/tree/master/pkgs/ib-tws). 

The only problem I still encounter is when trying to open news in the browser, which gives me a firefox error _Couldn't load XPCOM_, which I have no clue how to resolve.
