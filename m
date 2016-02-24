From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl broken on darwin
Date: Wed, 24 Feb 2016 08:28:48 +0000
Message-ID: <13401.c188137935@nixpkgs.nixlore.dev>
In-Reply-To: <13401@nixpkgs.nixlore.dev>
References: <13401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13401#issuecomment-188137935
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan I also only started using nix recently. What was really helpful in finding problems was to follow these instructions: https://nixos.org/wiki/Debugging_a_Nix_Package "Step Through Build Phases" and then view the step by step output. You should try to find out why "patching file Configure
Hunk #1 FAILED at 579."
