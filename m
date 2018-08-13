From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.4.0 -> 3.6.2
Date: Mon, 13 Aug 2018 01:43:18 +0000
Message-ID: <44942.c412388525@nixpkgs.nixlore.dev>
In-Reply-To: <44942@nixpkgs.nixlore.dev>
References: <44942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44942#issuecomment-412388525
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I'm sorry I'm not seeing what is pulling in this openmodelica dependency?

I tried adding openscenegraph_3_6_2 as the package in my ~/.config/nixpkgs/config.nix and then calling nix-store --query --references (nix-instantiate '<nixpkgs>' -A openscenegraph_3_6_2) but I still don't see what is pulling it in... Any help?
