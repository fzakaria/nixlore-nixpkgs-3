From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Wed, 09 Aug 2017 12:36:45 +0000
Message-ID: <27602.c321242549@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-321242549
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed `fdt_copy_node_names` doesn't seem to exist on the latest U-Boot environment and it's also ripped out from the sources, so that can't be relied on.

So indeed it could be best to package the U-Boots in nixpkgs.
