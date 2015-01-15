From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Thu, 15 Jan 2015 16:09:05 +0000
Message-ID: <5655.c70109645@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-70109645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into how to best handle these `CC` and `CXX` vars, and probably file a PR (against staging).
