From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mailpile now available as 1.0rc1
Date: Thu, 10 Aug 2017 18:17:37 +0000
Message-ID: <28111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28111
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The [existing Mailpile package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/mailpile/default.nix) has been untouched for a while, since the Mailpile devs [suggested not to use it yet](https://github.com/NixOS/nixpkgs/pull/23058#issuecomment-283515104). Now, it's [available for Debian](https://www.mailpile.is/download/linux.html) and was announced at [SHA2017](https://media.ccc.de/v/SHA2017-101-mailpile) that it's ready for 1.0rc1.

It'd be great to have both the package and [service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/mailpile.nix) updated to follow the release candidates.

The maintainer for this package is: @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28111
