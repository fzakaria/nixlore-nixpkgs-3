From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundix fails on cairo
Date: Thu, 28 May 2020 02:06:18 +0000
Message-ID: <88912.c635049254@nixpkgs.nixlore.dev>
In-Reply-To: <88912@nixpkgs.nixlore.dev>
References: <88912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88912#issuecomment-635049254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don’t install libraries through `nix-env` or `systemPackages`, use `nix-shell` instead. See https://nixos.wiki/wiki/FAQ/Libraries for details
