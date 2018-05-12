From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulp node package breaks with error about asyncWrite.
Date: Sat, 12 May 2018 16:35:44 +0000
Message-ID: <40406.c388567033@nixpkgs.nixlore.dev>
In-Reply-To: <40406@nixpkgs.nixlore.dev>
References: <40406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40406#issuecomment-388567033
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg I tried to create a derivation for this manually with node2nix and got the same issue, so it might be a node2nix issue under the hood, maybe?
