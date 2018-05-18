From: "plumps" <plumps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Fri, 18 May 2018 10:27:22 +0000
Message-ID: <31479.c390165532@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-390165532
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an issue with the zotero and a missing **libX11-xcb.so.1** atm:

```
/nix/store/7jwflsnyg92p8x31h9dxpyl4xx70vhak-zotero-fhs-env/bin/zotero-fhs-env /nix/store/pn5gywigh5fcm4pjlmzc19ky5qfxfdw0-zotero-5.0.35.1-pkg/bin/zotero
XPCOMGlueLoad error for file /nix/store/pn5gywigh5fcm4pjlmzc19ky5qfxfdw0-zotero-5.0.35.1-pkg/data/libxul.so:
libX11-xcb.so.1: cannot open shared object file: No such file or directory
Couldn't load XPCOM.
```
