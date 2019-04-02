From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks update
Date: Tue, 02 Apr 2019 17:10:48 +0000
Message-ID: <57010.c479099901@nixpkgs.nixlore.dev>
In-Reply-To: <57010@nixpkgs.nixlore.dev>
References: <57010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57010#issuecomment-479099901
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I guess it's been tested enough by being on master for almost a month.  But I see it broke [some `torchPackages`](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.torchPackages.torch.x86_64-linux) and now I ported that problem to 19.03 :-/ (I realized after pushing).
