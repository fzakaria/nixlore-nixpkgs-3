From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help packaging ppxlib
Date: Mon, 02 Jul 2018 15:54:19 +0000
Message-ID: <42738.c401850886@nixpkgs.nixlore.dev>
In-Reply-To: <42738@nixpkgs.nixlore.dev>
References: <42738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42738#issuecomment-401850886
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the following trick: use `nix-prefetch-url --unpack https://...` to download the file, store it in the Nix store, and get its hash. Then you can copy-paste it and you won't have to download it again.
