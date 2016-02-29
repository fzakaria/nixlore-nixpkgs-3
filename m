From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo searches specific system directories for SSL certs
Date: Mon, 29 Feb 2016 14:25:02 +0000
Message-ID: <13414.c190229900@nixpkgs.nixlore.dev>
In-Reply-To: <13414@nixpkgs.nixlore.dev>
References: <13414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13414#issuecomment-190229900
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. Calling cargo with `SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt cargo build` works.
