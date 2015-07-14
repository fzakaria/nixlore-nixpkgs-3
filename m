From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 19:29:36 +0000
Message-ID: <8800.c121349336@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121349336
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden I was trying that right now :P.

Do you know how to find missing files. node-webkit is a big black box to me and having error messages like:

```
replacing old ‘node-webkit-0.11.2’
installing ‘node-webkit-0.12.2’
these derivations will be built:
  /nix/store/k43449b1gv43pjpjvj2rww077nxq046b-node-webkit-0.12.2.drv
building path(s) ‘/nix/store/blpkrk7dhv1rcy4bv79w4p305sypmbsf-node-webkit-0.12.2’
unpacking sources
unpacking source archive /nix/store/nbsifzfq2075gldn96w4kf2i9ryc41ka-nwjs-v0.12.2-linux-x64.tar.gz
source root is nwjs-v0.12.2-linux-x64
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
stat: No such file or directory
```

does not really help.
