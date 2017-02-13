From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Mon, 13 Feb 2017 16:52:33 +0000
Message-ID: <21943.c279450766@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-279450766
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar eh, the VM-based stuff also breaks inside VMWare and other things. None of today's cloud environments support nested virtualization and they're becoming more and more mainstream. I haven't had a chance to refactor this to share code across `nixos-install` and this yet, but I think it'll be quite a bit prettier than this. Dismissing it as inherently harder to maintain seems premature.
