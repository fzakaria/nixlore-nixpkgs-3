From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnustep (unar)
Date: Sat, 26 Dec 2026 09:18:44 +0000
Message-ID: <607207.c8089551525@nixpkgs.nixlore.dev>
In-Reply-To: <607207@nixpkgs.nixlore.dev>
References: <607207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607207#issuecomment-8089551525
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You either merge it with configuration.nix or place it in a file next to it and list it in configuration.nix's imports = [...].
