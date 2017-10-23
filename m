From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot.nix: fallback to interactive password entry when no keyfile found
Date: Mon, 23 Oct 2017 20:28:13 +0000
Message-ID: <30416.c338786385@nixpkgs.nixlore.dev>
In-Reply-To: <30416@nixpkgs.nixlore.dev>
References: <30416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30416#issuecomment-338786385
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit implementing an option `fallback` guarding the interactive prompt. It is set to `false` by default and thus backward compatible.
I am open to bikeshedding about the name of the option.
I tested all the 4 combination of {key file is present}×{fallback==true} on my computer. It works for me™
