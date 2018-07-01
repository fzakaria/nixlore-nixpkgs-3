From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System mostly broken after nix-channel --update
Date: Sun, 01 Jul 2018 09:21:18 +0000
Message-ID: <42831.c401594856@nixpkgs.nixlore.dev>
In-Reply-To: <42831@nixpkgs.nixlore.dev>
References: <42831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42831#issuecomment-401594856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Channel updates only when rebuilds have finished and the `tested` job suceeded.  I now used `nix-channel --update` on my 18.03 system, getting to the same version `2f06e04b74e`, and everything got downloaded from cache (hundreds of MBs compressed).
