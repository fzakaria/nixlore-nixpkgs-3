From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium not working with xmonad?
Date: Sat, 22 Feb 2020 03:02:36 +0000
Message-ID: <80749.c589910860@nixpkgs.nixlore.dev>
In-Reply-To: <80749@nixpkgs.nixlore.dev>
References: <80749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80749#issuecomment-589910860
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu
running: nix-build "<nixpkgs>" -A vscodium --check, threw this error:
searching for dependencies of /nix/store/djsy1j7d9b58543853wywaizia9qz0j4-vscodium-1.41.0/lib/vscode/libEGL.so
derivation '/nix/store/xi8pmp59yjh3s57dnkqykka5imz6nvng-vscodium-1.41.0.drv' may not be deterministic: output '/nix/store/djsy1j7d9b58543853wywaizia9qz0j4-vscodium-1.41.0' differs
error: build of '/nix/store/xi8pmp59yjh3s57dnkqykka5imz6nvng-vscodium-1.41.0.drv' failed

i didn't past the whole output because it's too long
