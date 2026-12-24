From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neutarr: init at 1.12.0
Date: Thu, 24 Dec 2026 12:51:25 +0000
Message-ID: <606896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224125125.gLuzIIobw-1mDKZ03PxFr9ykMfGBJO7c05CjXuF88TQ@z>

Adds [NeutArr](https://github.com/I-am-PUID-0/NeutArr), an automated missing-media hunter and quality upgrader for *arr apps.

The package builds from the upstream tag and runs the upstream unittest suite (291 tests, 9 skipped). A small patch teaches the timezone lookup about NixOS's `/etc/zoneinfo` location so `TZ` is honoured instead of forcing UTC.

## Things done

- [x] Built on `x86_64-linux`; 291 tests run and pass (9 skipped), install check passes.

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606896
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
