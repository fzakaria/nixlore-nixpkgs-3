From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: fix build on armv6l
Date: Sun, 09 Jun 2019 07:26:16 +0000
Message-ID: <62873.c500191748@nixpkgs.nixlore.dev>
In-Reply-To: <62873@nixpkgs.nixlore.dev>
References: <62873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62873#issuecomment-500191748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see darwin has been broken since the 9.12 -> 9.14 update.  _It was hard to detect beforehand... I had to force a [Hydra build attempt](https://hydra.nixos.org/build/94446743) now, because of the bad state Hydra's Darwin is in._
