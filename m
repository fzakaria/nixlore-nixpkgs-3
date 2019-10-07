From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 07 Oct 2019 14:57:56 +0000
Message-ID: <65041.c539053248@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-539053248
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites It works with `cudatoolkit_10` now, probably there were some changes in CUDA regarding convolutional layers. Would you mind updating it: `all-packages.nix#L2493` and `all-packages.nix#L2507`?
