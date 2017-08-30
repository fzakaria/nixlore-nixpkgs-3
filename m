From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.4.1 -> 5.4.2
Date: Wed, 30 Aug 2017 00:50:07 +0000
Message-ID: <28717.c325845552@nixpkgs.nixlore.dev>
In-Reply-To: <28717@nixpkgs.nixlore.dev>
References: <28717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28717#issuecomment-325845552
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this using nix-build. Worked fine, no issues running zsh resulting binary. Also tested compilation of all pkgs that depend on this change and they all built fine as well. This looks good to merge to me :+1:
