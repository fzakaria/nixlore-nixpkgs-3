From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-bootstrap-tools-cross.nix build failure
Date: Thu, 14 May 2015 02:54:41 +0000
Message-ID: <7834.c101889286@nixpkgs.nixlore.dev>
In-Reply-To: <7834@nixpkgs.nixlore.dev>
References: <7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7834#issuecomment-101889286
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an answer for you, but this actually reminds me that it might pay to make bootstrap tools of all flavors into dedicated hydra targets, possibly marked as sticky for the ones we're actually using. That way when stuff breaks like this, we notice quickly.
