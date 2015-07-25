From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insanity: polkit depends on spidermonkey
Date: Sat, 25 Jul 2015 19:49:58 +0000
Message-ID: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing the offender:

```
[deepfire@andromedae:~/src/nixpkgs]$ head -n3 pkgs/development/libraries/polkit/default.nix
{ stdenv, fetchurl, pkgconfig, glib, expat, pam, intltool, spidermonkey
, gobjectIntrospection, libxslt, docbook_xsl, docbook_xml_dtd_412
, useSystemd ? stdenv.isLinux, systemd }:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8989
