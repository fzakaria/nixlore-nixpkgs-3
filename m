From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 10:01:07 +0000
Message-ID: <76542.c633491393@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633491393
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you still wanted to delay, `staging-next` is not broken in that way... but right now `nixos-unstable` channel is [blocked](https://github.com/NixOS/nixpkgs/issues/88618) anyway (even evaluating the jobset on Hydra, so there are automatic tests only from `unstable-small`, etc).
