From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: Add kernel modules for shared folders support
Date: Wed, 27 May 2015 15:55:26 +0000
Message-ID: <8004.c105972401@nixpkgs.nixlore.dev>
In-Reply-To: <8004@nixpkgs.nixlore.dev>
References: <8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8004#issuecomment-105972401
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joamaki it could just end up looking like "if kernel modules boolean then we force the kernel headers expression, otherwise there's no dependency"
