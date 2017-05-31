From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 08:53:24 +0000
Message-ID: <26250.c305127964@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305127964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olejorgenb: can you try this pair of commits? https://github.com/NixOS/nixpkgs/pull/26272  You probably want to pick them atop some version of 17.03.  (My current GPU is too new for 304.)
