From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not change current directory
Date: Tue, 20 Nov 2018 01:38:42 +0000
Message-ID: <50778.c440105160@nixpkgs.nixlore.dev>
In-Reply-To: <50778@nixpkgs.nixlore.dev>
References: <50778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50778#issuecomment-440105160
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s9gf4ult, it sounds like you need https://github.com/dezgeg/nix-debug-shell

(We should provide it Nixpkgs, after fixing [readlink](https://github.com/dezgeg/nix-debug-shell/blob/6036010a46710cb672af9c591c6fc6157f0aba75/nix-debug-shell#L3) incompatibility with Darwin.)
