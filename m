From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.32.1 -> 0.33.0
Date: Sat, 07 Mar 2020 19:02:47 +0000
Message-ID: <81946.c596127474@nixpkgs.nixlore.dev>
In-Reply-To: <81946@nixpkgs.nixlore.dev>
References: <81946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81946#issuecomment-596127474
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the following command : `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 81946"`

It can be found in the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#chap-reviewing-contributions).

From what I have [read in the doc](https://nixos.org/nixpkgs/manual/), you should be able to run nixpkgs-review in your project with: 
```
nix run nixpkgs.nixpkgs-review -c nixpkgs-review rev HEAD
```

For the broken package, I am not an expert as well, I would recommend you to ask for help on [nixos discourse](https://discourse.nixos.org/).

Thank you for contributing to the project! :)
