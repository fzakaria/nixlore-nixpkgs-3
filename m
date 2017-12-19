From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm builds twice :(
Date: Tue, 19 Dec 2017 22:50:55 +0000
Message-ID: <32869.c352911075@nixpkgs.nixlore.dev>
In-Reply-To: <32869@nixpkgs.nixlore.dev>
References: <32869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32869#issuecomment-352911075
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe only builds twice if you do:

`nix-build -A llvmPackages_5`

or mention `llvm_5.man` explicitly?

Hmm, sorry for noise.
