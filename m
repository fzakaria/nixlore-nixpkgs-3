From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: datadog: process config + fix config loading
Date: Fri, 28 Apr 2017 14:04:01 +0000
Message-ID: <25288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25288
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two changes to datadog module:

1) support `processConfig` option: https://github.com/NixOS/nixpkgs/commit/c5d4f0db9f788199553f9c0fced4e6b25600ad74

2) fix config loading: https://github.com/NixOS/nixpkgs/commit/bdabc6f730218559f4605e5872b80dc0cd918704

@rbvermaa @edolstra @thoughtpolice 

It was tested on 17.03, I'll also cherry-pick to mater.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25288
base-commit: ff22e6979d7ee758a8da1d807a9bc8e9561b2131
