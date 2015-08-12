From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta priority is ignored
Date: Wed, 12 Aug 2015 22:32:04 +0000
Message-ID: <7425.c130467359@nixpkgs.nixlore.dev>
In-Reply-To: <7425@nixpkgs.nixlore.dev>
References: <7425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7425#issuecomment-130467359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu: I'm a bit late, but it seems to me one should use `pkg.overrideDerivation` instead of `lib.overrideDerviation pkg`.
