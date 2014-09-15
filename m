From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix uses deprecated ghc-pkg package databases
Date: Mon, 15 Sep 2014 07:50:44 +0000
Message-ID: <4062.c55561031@nixpkgs.nixlore.dev>
In-Reply-To: <4062@nixpkgs.nixlore.dev>
References: <4062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4062#issuecomment-55561031
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably a bad idea to override `extraConfigureFlags`. That is an internal field.
