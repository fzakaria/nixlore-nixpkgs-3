From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Library function mapAttrsToList depends on implementation
Date: Thu, 09 Aug 2018 10:53:28 +0000
Message-ID: <44814.c411718424@nixpkgs.nixlore.dev>
In-Reply-To: <44814@nixpkgs.nixlore.dev>
References: <44814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44814#issuecomment-411718424
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`builtins.attrNames` is documented to return the keys in alphabetical order: https://nixos.org/nix/manual/#ssec-builtins
