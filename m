From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: test-driver for mypy 0.770
Date: Fri, 27 Mar 2020 07:41:11 +0000
Message-ID: <83471.rc399082234@nixpkgs.nixlore.dev>
In-Reply-To: <83471.rc399080889@nixpkgs.nixlore.dev>
References: <83471@nixpkgs.nixlore.dev> <83471.rc399080889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83471#discussion_r399082234
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -19,6 +20,7 @@
>  import tempfile
>  import time
>  import unicodedata
> +import io

Ha, thats a leftover from a previous try with IO.
