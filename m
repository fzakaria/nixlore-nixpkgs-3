From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Mon, 10 Jul 2017 09:45:23 +0000
Message-ID: <18223.c314058049@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-314058049
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robx did you unset SSL_CERT_FILE and NIX_SSL_CERT_FILE? `nix-build && SSL_CERT_FILE= NIX_SSL_CERT_FILE= ./result-bin/bin/bar` still fails for me on Darwin with the above gist.
