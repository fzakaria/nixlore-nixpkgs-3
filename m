From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom-STA failed to build on linux kernel > 4.9 & nixos 17.03
Date: Mon, 24 Jul 2017 08:14:56 +0000
Message-ID: <27607.c317350949@nixpkgs.nixlore.dev>
In-Reply-To: <27607@nixpkgs.nixlore.dev>
References: <27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27607#issuecomment-317350949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably requires some backports from master like daf674491eab3e68a653308ba36f5e5005fd58a7 and c71233f12cb976b259e88ee4300687df26e5377d (@aszlig maybe?)
