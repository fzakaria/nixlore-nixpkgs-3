From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 5: 5.0.0 -> 5.0.1
Date: Fri, 22 Dec 2017 11:13:29 +0000
Message-ID: <32870.r85290707@nixpkgs.nixlore.dev>
In-Reply-To: <32870@nixpkgs.nixlore.dev>
References: <32870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32870#pullrequestreview-85290707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`llvmPackages` and `mesa_noglu` build OK; clang compiles hello-world.

It would be nice if someone tested Darwin a little before we unleash Hydra.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
