From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libopus doesn't compile
Date: Tue, 24 Nov 2015 07:26:38 +0000
Message-ID: <11232.c159182098@nixpkgs.nixlore.dev>
In-Reply-To: <11232@nixpkgs.nixlore.dev>
References: <11232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11232#issuecomment-159182098
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume `x86_64-linux`, right? On that exact commit it builds on Hydra, and also `--check` locally succeeds for me. I suspect the problem is worked around by using chrooted builds.
