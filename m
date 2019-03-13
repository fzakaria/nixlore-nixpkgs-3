From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [19.03] Sway 1.0
Date: Wed, 13 Mar 2019 22:50:35 +0000
Message-ID: <57601.c472637042@nixpkgs.nixlore.dev>
In-Reply-To: <57601@nixpkgs.nixlore.dev>
References: <57601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57601#issuecomment-472637042
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, 12 commits, there was quite some activity after the branch-off :)

I've successfully tested it with `quemu` (it required `-vga qxl` but I should probably use that anyway). There where a few minor problems but I'm pretty certain that's due to my `qemu` setup / virtualisation (there are also a few related issues in the Sway repository).
