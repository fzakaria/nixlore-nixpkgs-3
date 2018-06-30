From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antimony fails to build
Date: Sat, 30 Jun 2018 13:58:07 +0000
Message-ID: <42811.c401542906@nixpkgs.nixlore.dev>
In-Reply-To: <42811@nixpkgs.nixlore.dev>
References: <42811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42811#issuecomment-401542906
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.antimony.x86_64-linux

Something in this diff broke it: https://hydra.nixos.org/api/scmdiff?rev1=55f2889baeb98a650d19948e2db9c01ae7f94edf&type=git&branch=&rev2=f0d6411c22d91723fef3f935adf35c7884a4dc76&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git
