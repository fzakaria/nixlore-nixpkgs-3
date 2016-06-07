From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git does not work inside of nix-shell
Date: Tue, 07 Jun 2016 07:22:19 +0000
Message-ID: <16031.c224200581@nixpkgs.nixlore.dev>
In-Reply-To: <16031@nixpkgs.nixlore.dev>
References: <16031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16031#issuecomment-224200581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can indeed fix it for now by setting the `shellHook` or, in the case you're running NixOS, by setting `environment.variables."SSL_CERT_FILE" = "/etc/ssl/certs/ca-bundle.crt";`.
Because this is a duplicate of the issues you refer to I am closing this.
