From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos cannot be installed because whois 5.1.1 no longer exists
Date: Thu, 15 May 2014 08:39:24 +0000
Message-ID: <2652.c43182347@nixpkgs.nixlore.dev>
In-Reply-To: <2652@nixpkgs.nixlore.dev>
References: <2652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2652#issuecomment-43182347
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the problem: https://github.com/NixOS/nixpkgs/blob/48fb891646dbce4ef0a4cc4c827e4bf3ff17bd0c/pkgs/tools/security/mkpasswd/default.nix#L7-L10

Another person submitted a pull request https://github.com/NixOS/nixpkgs/pull/2653
