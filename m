From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin breakage is blocking nixpkgs-unstable and staging-19.09
Date: Thu, 12 Dec 2019 08:57:08 +0000
Message-ID: <72146.c564912200@nixpkgs.nixlore.dev>
In-Reply-To: <72146@nixpkgs.nixlore.dev>
References: <72146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72146#issuecomment-564912200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it [succeeded](https://nix-cache.s3.amazonaws.com/log/zpaf5padcz7d2lv6ag0pgcwy2mvmknv2-swift-corefoundation.drv).  It doesn't seem the retry happened, but I'll hope it works; let's close until we encounter the issue again.
