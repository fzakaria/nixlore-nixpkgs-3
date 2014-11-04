From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: environment: Add environment.noDefaultNixPath option.
Date: Tue, 04 Nov 2014 21:36:11 +0000
Message-ID: <4836.c61718938@nixpkgs.nixlore.dev>
In-Reply-To: <4836@nixpkgs.nixlore.dev>
References: <4836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4836#issuecomment-61718938
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'e right. It works in the (documented) environment.variables too:

environment.variables.NIX_PATH = pkgs.lib.mkForce ...;

Should we at least mention how to force variables in the description of environment.variables?
