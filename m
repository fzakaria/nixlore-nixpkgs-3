From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: custom buildInputs not on PATH
Date: Fri, 08 Jun 2018 20:51:23 +0000
Message-ID: <41613.c395886609@nixpkgs.nixlore.dev>
In-Reply-To: <41613@nixpkgs.nixlore.dev>
References: <41613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41613#issuecomment-395886609
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that specific to this package? Regarding `buildInputs`, the [docs](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies) say:
> These often are programs/libraries used by the new derivation at *run*-time...
