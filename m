From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Cygwin hooks for stdenvNative and cygwin fixes for various packages
Date: Thu, 28 May 2015 08:17:31 +0000
Message-ID: <6101.c106225709@nixpkgs.nixlore.dev>
In-Reply-To: <6101@nixpkgs.nixlore.dev>
References: <6101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6101#issuecomment-106225709
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"if" was used instead of "stdenv.lib.optional/stdenv.lib.optionals/stdenv.lib.optionalString" to not trigger stdenv rebuild.
