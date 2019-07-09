From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build Aarch64
Date: Tue, 09 Jul 2019 11:48:29 +0000
Message-ID: <63875.c509610031@nixpkgs.nixlore.dev>
In-Reply-To: <63875@nixpkgs.nixlore.dev>
References: <63875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63875#issuecomment-509610031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the darwin problem probably blocks merging to master, due to breaking a few thousand [darwin builds](https://hydra.nixos.org/eval/1529292?compare=1528940).  Lemme try this: https://github.com/NixOS/nixpkgs/pull/64500
