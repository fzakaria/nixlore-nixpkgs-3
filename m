From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UX: unset name results in unhelpful error message
Date: Wed, 01 Mar 2023 15:51:33 +0000
Message-ID: <75881.c1450379320@nixpkgs.nixlore.dev>
In-Reply-To: <75881@nixpkgs.nixlore.dev>
References: <75881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75881#issuecomment-1450379320
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nowadays no name/pname fails with
```
error:
       … while calling the 'derivationStrict' builtin

         at <nix/derivation-internal.nix>:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … in the attrset passed as argument to builtins.derivationStrict

         at «none»:0: (source not available)

       error: attribute 'name' missing
```
