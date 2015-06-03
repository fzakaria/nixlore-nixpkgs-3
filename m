From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLAS on OSX
Date: Wed, 03 Jun 2015 06:42:53 +0000
Message-ID: <8146.c108212244@nixpkgs.nixlore.dev>
In-Reply-To: <8146@nixpkgs.nixlore.dev>
References: <8146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8146#issuecomment-108212244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your place I would just try again; perhaps you'll get more lucky. I rather think we should purge atlas from default dependencies, as build-time auto-tuning goes against nix principles.
