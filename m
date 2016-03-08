From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl doesn't work in nix-shell because of $SSL_CERT_FILE=/no-cert-file.crt default
Date: Tue, 08 Mar 2016 12:44:00 +0000
Message-ID: <13744.c193769614@nixpkgs.nixlore.dev>
In-Reply-To: <13744@nixpkgs.nixlore.dev>
References: <13744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13744#issuecomment-193769614
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some system information. This happens for me before 39609a0c9414b398330e42f872e7358e30e133dd, too. Indeed, with this new commit there's a new workaround to set `SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt` in `configuration.nix` or something smiliar.
