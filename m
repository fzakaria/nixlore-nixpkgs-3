From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: castxml cannot find stddef.h under nix-shell
Date: Sun, 11 Aug 2019 10:50:45 +0000
Message-ID: <66456.c520218430@nixpkgs.nixlore.dev>
In-Reply-To: <66456@nixpkgs.nixlore.dev>
References: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456#issuecomment-520218430
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
> hi, so current nixpkgs's ns3 can't build the bindings but I've seen on ns-3 mailing list other people having a hard time building them so I was waiting ns-3.30 to try again.

This bug has nothing to do with ns-3 or pybindgen. I have already reduced it to a minimal example that only installs pygccxml, see above. pygccxml is already the latest release in nixpkgs: 1.9.1, same as on https://github.com/gccxml/pygccxml/releases
