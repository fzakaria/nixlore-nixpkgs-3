From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Mon, 07 Nov 2016 14:50:08 +0000
Message-ID: <16540.rc86789549@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86789549
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/specs/Unifdef.xcspec b/pkgs/development/tools/xcbuild/specs/Unifdef.xcspec
> @@ -0,0 +1,32 @@
> +/*
> +    Unifdef.xcspec
> +
> +    Copyright (c) 2014 Apple, Inc.
> +    All rights reserved.

Not sure people will be very happy with an "All rights reserved" Apple file living in this repo 😦 

I'm guessing it doesn't exist anywhere else public? If so, I think our best bet is to shove all these files into a git repo somewhere that we fetch from the xcbuild expression.
