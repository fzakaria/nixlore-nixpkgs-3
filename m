From: "amosbird" <amosbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to change all nix packages' RUNPATH to RPATH?
Date: Fri, 08 Jul 2016 06:48:56 +0000
Message-ID: <16767.c231288001@nixpkgs.nixlore.dev>
In-Reply-To: <16767@nixpkgs.nixlore.dev>
References: <16767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16767#issuecomment-231288001
X-GitHub-Login: amosbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've cloned the `nixpkgs` repo and dropped the newdtags patch. After installing a brand new nix-env toolset, removing all the nix store and profiles, I did `nix-env -f /path/to/my/nixpkgs -i binutils`. It was compiling for a long time and finally gave me a confliction. What should I do?
