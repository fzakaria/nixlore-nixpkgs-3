From: "dxcently" <dxcently@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Mon, 21 Apr 2025 04:44:22 +0000
Message-ID: <19154.c2817618891@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-2817618891
X-GitHub-Login: dxcently
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken. I've solved this problem before by doing what @Occhioverde mentioned a few months back with `programs.k3b`. Using `kdePackages.k3b` though does not have the option to choose alternative paths from the nix store.
