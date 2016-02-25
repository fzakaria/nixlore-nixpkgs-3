From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: libgcrypt11 url not working
Date: Thu, 25 Feb 2016 07:34:42 +0000
Message-ID: <13363.c188652983@nixpkgs.nixlore.dev>
In-Reply-To: <13363@nixpkgs.nixlore.dev>
References: <13363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13363#issuecomment-188652983
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the problem is really in outdated channel https://github.com/NixOS/nixpkgs/issues/13439 and one can work around it by `nix-prefetch-url` on the mirrored file(s)?
