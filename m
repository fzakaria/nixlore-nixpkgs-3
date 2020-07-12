From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gssdp fails to build
Date: Sun, 12 Jul 2020 01:11:43 +0000
Message-ID: <77646.c657157904@nixpkgs.nixlore.dev>
In-Reply-To: <77646@nixpkgs.nixlore.dev>
References: <77646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77646#issuecomment-657157904
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you building that? It looks like you have `i686` machine, not `x86_64`.

I cannot reproduce with `nix-build -A pkgsi686Linux.gssdp -A gssdp` on 8d05772134f17180fb2711d0660702dae2a67313, not even with 1.2.1 on 7827d3f4.
