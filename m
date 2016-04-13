From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Wed, 13 Apr 2016 19:04:39 +0000
Message-ID: <14664.c209597188@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-209597188
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is http://hydra.nixos.org/jobset/nixpkgs/cross-trunk but I don't think anyone has looked there in years.

I did build all the ARM tarballs (including armv5tel) quite recently, probably there are some useful commits left there as well:
cdef1cdd384601ee92c021dad6450733badc9e1f
