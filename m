From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: security update
Date: Thu, 19 Mar 2015 19:22:31 +0000
Message-ID: <6903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://openssl.org/news/secadv_20150319.txt

./cert-file.patch needed to be changed due to formatting-only stuff,
and original version was retained to support 1.0.1j.

It's a mass-rebuild, but I guess many may want this directly in master and 14.12.
BTW, Hydra doesn't evaluate, and all except darwin are idling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6903
base-commit: 14fc74054ba3861b7f14ad7e26011ba9fbe5cee3
