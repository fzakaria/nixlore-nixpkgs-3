From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: use autoconf patch and remove in-house patching
Date: Fri, 20 Nov 2015 11:32:29 +0000
Message-ID: <11127.c158368854@nixpkgs.nixlore.dev>
In-Reply-To: <11127@nixpkgs.nixlore.dev>
References: <11127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11127#issuecomment-158368854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I anticipate removing `sharedLibrary` changes semantics on darwin and cygwin, but maybe they will be OK (Hydra.nixos.org won't tell anytime soon).
