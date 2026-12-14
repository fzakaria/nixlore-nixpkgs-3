From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 23:29:25 +0000
Message-ID: <602133.c7717446889@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#issuecomment-7717446889
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214232925.kwM5d_Ece-Zmi-H0MXOphx5ImrKeiPOenbNXiy9dy9k@z>

> I think we can rely on users organically adding these targets as they need them.

I agree! Especially since the nix expression needed to create a derivation of the simplest kind for a given board is quite small.
