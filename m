From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Thu, 13 Feb 2020 21:25:52 +0000
Message-ID: <79907.c585979302@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-585979302
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was upstream decision to use python in the build process (build-time only dependency).  I don't think we can do much about that.  EDIT: using some minimal python could be nice, though.
