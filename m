From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Thu, 28 Jan 2016 12:39:14 +0000
Message-ID: <11597.c176159098@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-176159098
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtbase` linking to libpq should be fixed by 363f667. I don't see a connection between qt and iodbc in the nix expressions.
