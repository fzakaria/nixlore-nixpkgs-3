From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Mon, 05 Jul 2021 21:17:50 +0000
Message-ID: <33296.c874333087@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-874333087
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `withPackages` as explained in https://nixos.org/manual/nixpkgs/stable/#sec-emacs-config.

`epdfinfo` should not be available in your terminal, but properly set up by the wrapper.
