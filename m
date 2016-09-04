From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Sun, 04 Sep 2016 11:33:17 +0000
Message-ID: <17822.c244598190@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-244598190
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good candidate why [ova fails to build](http://hydra.nixos.org/build/39888565/nixlog/10/raw).

Diff that broke ova generation: http://hydra.nixos.org/api/scmdiff?type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev2=986e64280e40edb7b03e40216204e2f7fbe4e396&rev1=6b20d5b75efb3e4c95f7dabbfe0e607c1205f9be&branch=
