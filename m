From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git package can't find it's ssl certs or something
Date: Sat, 27 Jun 2015 23:59:47 +0000
Message-ID: <8534.c116166835@nixpkgs.nixlore.dev>
In-Reply-To: <8534@nixpkgs.nixlore.dev>
References: <8534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8534#issuecomment-116166835
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems git uses openssl for transport and looking in the openssl directory in the store I see that `/nix/store/7lw0x4dgvmkh9w3cr5b0ri34ps0rkpwm-openssl-1.0.1m/etc/ssl/certs` is empty. Different from my system `/etc/ssl/certs` which is full of certs. This is very surprising that no one has noticed this because no way anything is working for anyone.
