From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start nix-shell with "waf" package
Date: Fri, 06 Mar 2020 05:10:07 +0000
Message-ID: <79909.c595603010@nixpkgs.nixlore.dev>
In-Reply-To: <79909@nixpkgs.nixlore.dev>
References: <79909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79909#issuecomment-595603010
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - waf was originally the binary itself. But we can move it to $out/bin/waf so that nix-shell works properly. See https://github.com/NixOS/nixpkgs/pull/81867
