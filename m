From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit: Split output breaks inflexible build systems (TensorFlow)
Date: Wed, 20 Sep 2017 19:35:32 +0000
Message-ID: <29575.c330957667@nixpkgs.nixlore.dev>
In-Reply-To: <29575@nixpkgs.nixlore.dev>
References: <29575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29575#issuecomment-330957667
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I certainly used `buildEnv` in at least one occasion (`libxml2Python`, still there); I expect `symlinkJoin` may cover a few more cases.  In some cases the builds don't even retain any reference to such unified trees.
