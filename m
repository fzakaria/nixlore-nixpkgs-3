From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 14:44:09 +0000
Message-ID: <12474.c172873695@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172873695
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It won't be on NixOS, to my knowledge — am I mistaken here?

No, NixOS doesn't put `/usr/bin` into `$PATH` but many packages do probe such paths because upstream made it so. We've patched some of these cases, but surely not all.
