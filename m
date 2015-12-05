From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: bash-4.3-p42 sha256sum wrong?
Date: Sat, 05 Dec 2015 00:49:17 +0000
Message-ID: <11475.c162119631@nixpkgs.nixlore.dev>
In-Reply-To: <11475@nixpkgs.nixlore.dev>
References: <11475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11475#issuecomment-162119631
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, curiously, it worked with `883109b36aebcd27aba5fe60de1e23d830c11e14`.
It broke after I rebiuld-switched into `34b5d193c0c0c02bd0f17b8af9d8fa9422c75782`, rebooted and attempted to re-enter the nix-shell environment.
