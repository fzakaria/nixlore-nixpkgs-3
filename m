From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: Change default src url
Date: Sat, 06 Feb 2016 20:45:55 +0000
Message-ID: <12851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12851
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changes the default src url away from http://curl.haxx.se
  to an official mirror because haxx.se resolves to https and
  bootstrap curl doesn't have https support.
  Please see https://github.com/NixOS/nixpkgs/issues/12816
  for more info.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12851
base-commit: 3c5fca9618241334f40bfd2199cdfabb4fad55ec
