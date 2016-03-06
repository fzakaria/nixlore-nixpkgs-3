From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Sun, 06 Mar 2016 21:37:46 +0000
Message-ID: <10874.c193001897@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-193001897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could have separate sets, but how would that go with passing dependencies into packages? Now we only put the attribute name in there, without specifying whether it's a native or cross package...
