From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8821ce: update for Linux 5.0 and 5.1 compatibility
Date: Sat, 25 May 2019 01:51:39 +0000
Message-ID: <61332.c495825931@nixpkgs.nixlore.dev>
In-Reply-To: <61332@nixpkgs.nixlore.dev>
References: <61332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61332#issuecomment-495825931
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this is better done out of the nixpkgs tree as it needs some work to keep it updated promptly in the presence of kernel changes. I'll keep maintaining [my derivation](https://github.com/acowley/dotfiles/blob/master/nix/rtl8821ce/default.nix) as long as I'm able to; anyone who finds their way here should feel free to use that.
