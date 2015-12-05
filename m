From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: bash-4.3-p42 sha256sum wrong?
Date: Sat, 05 Dec 2015 16:38:54 +0000
Message-ID: <11475.c162219933@nixpkgs.nixlore.dev>
In-Reply-To: <11475@nixpkgs.nixlore.dev>
References: <11475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11475#issuecomment-162219933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to cause mass rebuilds too often, so probably not yet. Currently there are thousands of various failures in the Hydra job. Those are independent, as Hydra doesn't re-download the patch, so I would prefer to move on with the fixing before staging merge, as it's much easier when binaries from Hydra are available.

Also, there's indication that some stdenv fixes will be needed in closure-size.
