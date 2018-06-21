From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i fails due to "unsupported builtin function 'buildenv'"
Date: Thu, 21 Jun 2018 07:43:05 +0000
Message-ID: <42319.c399007470@nixpkgs.nixlore.dev>
In-Reply-To: <42319@nixpkgs.nixlore.dev>
References: <42319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42319#issuecomment-399007470
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because the client version is newer than the nix-daemon version.
