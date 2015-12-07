From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: Generate Diffie-Hellman parameters
Date: Mon, 07 Dec 2015 09:08:03 +0000
Message-ID: <11505.c162454412@nixpkgs.nixlore.dev>
In-Reply-To: <11505@nixpkgs.nixlore.dev>
References: <11505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11505#issuecomment-162454412
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.

This should probably go in `programs` rather than `security`. However this is the kind of controversial PR. A whole nixos module for a few commands.

Also why would you contaminate `/etc` where you could just refer to the derivation directly for dhparams in specific services?
