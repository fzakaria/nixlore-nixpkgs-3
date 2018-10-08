From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Actually fix partitioning instructions.
Date: Mon, 08 Oct 2018 14:40:08 +0000
Message-ID: <48025.c427861199@nixpkgs.nixlore.dev>
In-Reply-To: <48025@nixpkgs.nixlore.dev>
References: <48025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48025#issuecomment-427861199
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, this causes parted to emit a warning that the partition is not aligned for proper performance. Not sure we can easily (or should try to) fix that here.
