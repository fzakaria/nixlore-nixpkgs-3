From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: guix: init at 0.15.0
Date: Mon, 09 Jul 2018 14:19:54 +0000
Message-ID: <43221.c403495725@nixpkgs.nixlore.dev>
In-Reply-To: <43221@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221#issuecomment-403495725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43221&attempt_id=7ad94685-df46-4423-9495-b351472a9608)

Attempted: guix

Partial log (click to expand)
```
checking for guile2... no
checking for guile... /nix/store/pjprm0hnxgd0zpmik8ixcpikb5klfrqp-guile-2.2.3/bin/guile
checking for Guile version >= 2.2... 2.2.3
checking for guild... /nix/store/pjprm0hnxgd0zpmik8ixcpikb5klfrqp-guile-2.2.3/bin/guild
checking for guile-config... /nix/store/pjprm0hnxgd0zpmik8ixcpikb5klfrqp-guile-2.2.3/bin/guile-config
checking if (gnutls) is available... yes
checking if (git) is available... no
configure: error: Guile-Git is missing; please install it.
builder for ‘/nix/store/w50vhq00rmn877dp6ajz8kv78w14kn92-guix-0.15.0.drv’ failed with exit code 1
error: build of ‘/nix/store/w50vhq00rmn877dp6ajz8kv78w14kn92-guix-0.15.0.drv’ failed
```
