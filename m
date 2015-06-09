From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildlog is randomly interleaved when using multiple cores
Date: Tue, 09 Jun 2015 21:09:12 +0000
Message-ID: <8254.c110505074@nixpkgs.nixlore.dev>
In-Reply-To: <8254@nixpkgs.nixlore.dev>
References: <8254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8254#issuecomment-110505074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's more about having an UI and it belongs rather to nix https://github.com/NixOS/nix, like #8252. BTW, it's one of the reasons I almost always use `-Q`. I then inspect the logs separately by `nix-store -l /nix/store/foobar.drv`.
