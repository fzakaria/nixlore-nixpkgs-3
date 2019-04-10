From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.11.0 -> 1.12.1
Date: Wed, 10 Apr 2019 08:45:15 +0000
Message-ID: <59222.r224834147@nixpkgs.nixlore.dev>
In-Reply-To: <59222@nixpkgs.nixlore.dev>
References: <59222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59222#pullrequestreview-224834147
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you check for updates in dependencies (`deps.nix`) ? There are usually some. It is recommended to do that even if the updated app builds fine.

There's a semi-automated process for updating `deps.nix` with `go2nix`, see https://nixos.org/nixpkgs/manual/#sec-language-go and https://github.com/kamilchm/go2nix .
(We also have `vgo2nix` for Go apps using Go modules, which doesn't apply here)
