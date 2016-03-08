From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl doesn't work in nix-shell because of $SSL_CERT_FILE=/no-cert-file.crt default
Date: Tue, 08 Mar 2016 08:32:31 +0000
Message-ID: <13744.c193662401@nixpkgs.nixlore.dev>
In-Reply-To: <13744@nixpkgs.nixlore.dev>
References: <13744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13744#issuecomment-193662401
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe even by reverting 39609a0c9414b398330e42f872e7358e30e133dd ?
