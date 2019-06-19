From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix electron crash when using file chooser dialog
Date: Wed, 19 Jun 2019 19:09:43 +0000
Message-ID: <55057.c503690927@nixpkgs.nixlore.dev>
In-Reply-To: <55057@nixpkgs.nixlore.dev>
References: <55057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55057#issuecomment-503690927
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wow. thanks @jtojnar for the explanation!  - I think we could even extend the github PR template with your text :)

re sandbox, I read this is the default, but to be sure I also checked with `nix-env --option sandbox true -i electron`
