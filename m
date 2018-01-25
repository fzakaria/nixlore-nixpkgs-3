From: "Llammissar" <Llammissar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing nix fails with perl local::lib
Date: Thu, 25 Jan 2018 13:42:06 +0000
Message-ID: <34251.c360469566@nixpkgs.nixlore.dev>
In-Reply-To: <34251@nixpkgs.nixlore.dev>
References: <34251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34251#issuecomment-360469566
X-GitHub-Login: Llammissar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this isn't just installing.  I just had the same problem with nix-build:
```
[0s] jwe29@jwe29-desktop ~/nix $ nix-build tools.nix
/nix/store/hlx4viisc6a6b003r9ik0viaa62hdl1y-perl-5.24.3/bin/perl: symbol lookup error: /opt/cas/lib/perl5/x86_64-linux-thread-multi/auto/Cwd/Cwd.so: undefined symbol: Perl_Istack_sp_ptr
```

I should have verified more thoroughly; sorry.

EDIT: Should probably update the title, but I'm not sure what to call it now.
