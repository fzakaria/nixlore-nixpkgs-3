From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute() can overwrite existing files in store if Nix is ran without sandboxing
Date: Tue, 14 Nov 2017 07:46:55 +0000
Message-ID: <31547.c344172791@nixpkgs.nixlore.dev>
In-Reply-To: <31547@nixpkgs.nixlore.dev>
References: <31547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31547#issuecomment-344172791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect sandboxing is now doable on Linux without being root, but there will probably always be cases where you can't use it.
