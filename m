From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual build: manual-combined.xml fails to validate
Date: Wed, 01 Aug 2018 18:36:52 +0000
Message-ID: <44312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44312
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/p6i3rxcgjhicgfkmw9p104cbbclhhbj8-nixos-manual-combined.drv' failed with exit code 3; last 10 log lines:
  manual-combined.xml:3: element info: Relax-NG validity error : Element book has extra content: info
       1  <?xml version="1.0"?>
       2  <book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="book-nixos-manual">
       3     <info>
       4          <title>NixOS Manual</title>
       5    <subtitle>Version 18.09
       6        </subtitle>
       7   </info>

  manual-combined.xml fails to validate
cannot build derivation '/nix/store/h6xdr2hilvvlmsc6i841pkr9pmmrxvql-nixos-manpages.drv': 1 dependencies couldn't be built
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.17, NixOS, 18.03.git.94bdeac (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.03.899.c87abfae79"`
 - nixpkgs: `/home/deepfire/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44312
