From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 02:20:25 +0000
Message-ID: <43018.c403182129@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403182129
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fatal: Unable to look up github.com (port 9418) (Name or service not known)

Is this because it uses `git://` instead of `https://`? Are only port 80 and 443 allowed on hydra?

> fixed-output derivation produced path '/nix/store/73k0mmh89swix0inbaja2a2q4n2d11kz-bazel-deps-2018-05-31-deps' with sha256 hash '080lz22irpqryrx09m66kv35aqz2fk1xsz4yhwz56h9rpny8d9ac'

That's exactly the hash I get on my Linux and Nixos boxes, so I must have something wrong on my darwin box.
