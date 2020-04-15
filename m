From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Wed, 15 Apr 2020 10:15:35 +0000
Message-ID: <85253.c613950212@nixpkgs.nixlore.dev>
In-Reply-To: <85253@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#issuecomment-613950212
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some minor improvements but it's basically a refactoring except for the Ozone "fix" and added deprecation note via `throw` (but the derivations for `chromium` and `chromium.override { enableVaapi = true; }` remain unchanged).
