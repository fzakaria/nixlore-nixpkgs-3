From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Thu, 14 Apr 2016 21:30:51 +0000
Message-ID: <10874.c210156544@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-210156544
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be a mistake to try to fix this issue perfectly in a single iteration. (holds more generally) 

Let's make a substantial improving step, e.g. excluding support for the canadian cross etc for now. We'll see after some time how it works out and we might reiterate. (Or not, if the issue won't be pressing enough anymore, but both are positive cases.)
