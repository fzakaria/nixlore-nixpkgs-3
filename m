From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p pandoc fails with circular dependency on Mac
Date: Tue, 19 Sep 2017 06:58:11 +0000
Message-ID: <29527.c330447812@nixpkgs.nixlore.dev>
In-Reply-To: <29527@nixpkgs.nixlore.dev>
References: <29527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29527#issuecomment-330447812
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I actually switched my NIX_PATH to nixpkgs-17.09-darwin and that seems to work. After I've installed nix on macOS, in multiuser mode, how can I update to master the root channel?
