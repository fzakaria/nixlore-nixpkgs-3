From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: init at 0.6.3 for Coq 8.8
Date: Wed, 02 May 2018 17:14:54 +0000
Message-ID: <39869.c386052590@nixpkgs.nixlore.dev>
In-Reply-To: <39869@nixpkgs.nixlore.dev>
References: <39869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39869#issuecomment-386052590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39869&attempt_id=1b3732da-8a1b-4b18-8a10-1aa3c95732df)

Attempted: coqPackages_8_8.dpdgraph

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
cp dpd2dot dpdusage /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3
shrinking /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3/lib/coq/8.8/user-contrib/dpdgraph/dpdgraph.cmxs
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3/lib  /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3/bin
patching script interpreter paths in /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3
checking for references to /build in /nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3...
/nix/store/jq4nyx679n262yc0f04zwxfkcdfgq4mq-coq8.8-dpdgraph-0.6.3
```
