From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: Set modulePath to the path to NixOS modules
Date: Sat, 06 Jun 2015 22:18:20 +0000
Message-ID: <8189.c109654343@nixpkgs.nixlore.dev>
In-Reply-To: <8189@nixpkgs.nixlore.dev>
References: <8189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8189#issuecomment-109654343
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy actually, I'm trying this out and it doesn't seem to help. Passing more `extraArgs` in eval-config.nix just tells lib/modules.nix to stick it into `_module.args`, which then fails in the exact same way :cry:
