From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc update problem
Date: Thu, 03 Mar 2016 11:20:53 +0000
Message-ID: <13629.c191713554@nixpkgs.nixlore.dev>
In-Reply-To: <13629@nixpkgs.nixlore.dev>
References: <13629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13629#issuecomment-191713554
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However on 16.03 there's a different problem before getting to this one:

```
Unpacking the bootstrap tools...
Patching the bootstrap tools...
patching /nix/store/ab3xql1f1vskhg9z1a1a4y0g45ngvqn0-bootstrap-tools/bin/[
...
patching /nix/store/ab3xql1f1vskhg9z1a1a4y0g45ngvqn0-bootstrap-tools/bin/patchelf
Bus error
```

I've got no idea what that's about.
