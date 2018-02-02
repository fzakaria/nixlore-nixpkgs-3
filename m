From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools-old: init at 0.1.19
Date: Fri, 02 Feb 2018 20:22:33 +0000
Message-ID: <34530.c362696437@nixpkgs.nixlore.dev>
In-Reply-To: <34530@nixpkgs.nixlore.dev>
References: <34530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34530#issuecomment-362696437
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough about nix yet to follow your suggestion. However, from what I gathered I'd have to override almost every attribute in the existing samtools derivation.
Diferent url and homepage, different dependencies, checks, and installation. The only thing in common is the description, license and `zlib` dependency.
