From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Wed, 12 Oct 2016 21:42:56 +0000
Message-ID: <1915.c253348491@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-253348491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the "native" ones are inputs meant to be executed on the build machine and the regular ones are meant to be executed on the host machines (using GNU terminology).
