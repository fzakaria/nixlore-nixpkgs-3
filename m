From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mysteriously inconsistent SSL Cert behavior with different nixpkgs versions / apps for a particular site
Date: Sat, 18 Jul 2015 07:37:16 +0000
Message-ID: <8867.c122509047@nixpkgs.nixlore.dev>
In-Reply-To: <8867@nixpkgs.nixlore.dev>
References: <8867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8867#issuecomment-122509047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that your curl can see that `SSL_CERT_FILE` variable? Beware of `nix-shell --pure` for this! EDIT: my `curl https://internal-tuner.pandora.com/` works fine.
