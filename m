From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Sun, 03 Feb 2019 15:24:58 +0000
Message-ID: <53407.c460061021@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407#issuecomment-460061021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Nix stores each library into its own prefix, we do not need `multilib`. 32 bit apps will use `pkgsi686Linux` and Nix will take care of this.
