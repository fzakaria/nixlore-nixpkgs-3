From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Sat, 09 Jun 2018 06:39:00 +0000
Message-ID: <41293.c395945055@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-395945055
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken spice-- which is critical because it's on the path to qemu.  I'd link hydra but can't find it for whatever reason.

@GrahamcOfBorg build spice qemu
