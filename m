From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: http://www.netlib.org/blas/blas.tgz hash mismatch
Date: Sat, 17 Oct 2015 12:10:21 +0000
Message-ID: <10420.c148912737@nixpkgs.nixlore.dev>
In-Reply-To: <10420@nixpkgs.nixlore.dev>
References: <10420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10420#issuecomment-148912737
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few packages still reference it. `nix-store -q --referrers /sandbox/nix/store/myxyjpxpjjqx1wda5j9q45qqx1z32kjz-blas-20110419.drv` should show what derivations use it directly, from those you have instantiated.
