From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Thu, 15 Aug 2019 20:48:19 +0000
Message-ID: <66444.c521791856@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-521791856
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `sh` extensions in 97a0d2c

Note that we need to keep `bin/itw-modularjdk.args` because it's referenced in the launchers though.

Re-tested manually and working as expected.
