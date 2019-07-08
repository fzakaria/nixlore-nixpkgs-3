From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: newly-enabled tests all fail
Date: Mon, 08 Jul 2019 00:24:34 +0000
Message-ID: <64416.c509042840@nixpkgs.nixlore.dev>
In-Reply-To: <64416@nixpkgs.nixlore.dev>
References: <64416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64416#issuecomment-509042840
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simon-weber, if you disable Nix' sandbox [1], does the build succeed? (I'm pretty sure sandboxing is causing the problem, but let's make sure.)

[1] https://nixos.org/nix/manual/#sec-conf-file
