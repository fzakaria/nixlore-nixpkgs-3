From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix evaluation with `allowAliases = false`
Date: Sat, 13 Oct 2018 22:37:09 +0000
Message-ID: <48339.c429580976@nixpkgs.nixlore.dev>
In-Reply-To: <48339@nixpkgs.nixlore.dev>
References: <48339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48339#issuecomment-429580976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48339&attempt_id=51230bb3-3638-4db8-9a20-a8beaba79949)

Attempted: haskellPackages.futhark

The following builds were skipped because they don't evaluate on x86_64-linux: soulseekqt

Partial log (click to expand)
```
copying path '/nix/store/xczsq2bh69xhlfysvvl0wxr762rhsnk8-streaming-commons-0.2.1.0-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/24mf4ff6a80xb4vfc9mqpv5frkjkb550-zlib-0.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hicisb7fxz6nnwksdna8piri7maznbag-conduit-extra-1.3.0-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/8q0v15wbgj015ml3ryrk7a8vnjvji315-streaming-commons-0.2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kxvf6d70wyd8j5wz9cablfn1mxy9vda2-xml-conduit-1.8.0.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/m40qrpwz42xzd2i0zkhrxcfv1yz184if-conduit-extra-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/499l7b5j9cfny1wjhvwy7m923df182ia-xml-conduit-1.8.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sxmx3zy1ckwppl1xppln22zc7p76p950-markdown-0.1.17.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fnwyxk69sgdsa6rasf5bvim5hzr0rhr2-futhark-0.6.2' from 'https://cache.nixos.org'...
/nix/store/fnwyxk69sgdsa6rasf5bvim5hzr0rhr2-futhark-0.6.2
```
