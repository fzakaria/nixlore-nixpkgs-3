From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Thu, 26 Dec 2019 04:37:02 +0000
Message-ID: <35362.c568967345@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-568967345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrissound It should probably be `<nixpkgs/nixos>`, unless you have `nixos` pointing to `nixos` directory of `nixpkgs` repository in your `NIX_PATH`.
