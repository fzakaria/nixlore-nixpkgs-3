From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.useSandbox needs documentation
Date: Sun, 04 Dec 2016 16:13:48 +0000
Message-ID: <20900.c264712853@nixpkgs.nixlore.dev>
In-Reply-To: <20900@nixpkgs.nixlore.dev>
References: <20900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20900#issuecomment-264712853
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox on the web.

If you go to the typical link for the Nixpkgs manual, https://nixos.org/nixos/manual/, you won't find anything. It's the first time I see the link you showed (although I am familiar with http://nixos.org/nixos/options.html). 

> Also, when one creates a pull request to the repo, the default text asks you to specify whether or not you use it.

A link is included to http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox. 

While it may be considered an implementation detail, I think it would be good if the NixOS options would mention the corresponding Nix option (so `nix.useSandbox` would mention `build-use-sandbox`).
