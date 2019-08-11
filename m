From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: castxml cannot find stddef.h under nix-shell
Date: Sun, 11 Aug 2019 11:24:48 +0000
Message-ID: <66456.c520220399@nixpkgs.nixlore.dev>
In-Reply-To: <66456@nixpkgs.nixlore.dev>
References: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456#issuecomment-520220399
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
> ns-3.30 patches pygccxml, not sure if that's to fix this bug or another one.

There is no bug outside `nix-shell`, so ns-3 doesn't even need to fix it. But how can ns-3 patch pygccxml if pygccxml is not even a part of ns-3? Can you link to something about ns-3 patching pygccxml?

By the way, ns-3 bindings build successfully in this Vagrant setup, which uses pybindgen from pypi: https://gitlab.com/nsnam/ns-3-dev/merge_requests/14
