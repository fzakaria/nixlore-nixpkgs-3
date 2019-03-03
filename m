From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make it easy for nix-copy-closure copy all contents of /nix/store
Date: Sun, 03 Mar 2019 08:07:37 +0000
Message-ID: <56574.c468999200@nixpkgs.nixlore.dev>
In-Reply-To: <56574@nixpkgs.nixlore.dev>
References: <56574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56574#issuecomment-468999200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-copy-closure` has been replaced by the `nix copy` command, and what you're looking for exists there: `nix copy --all`.
