From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: don't use jemalloc w/musl
Date: Mon, 10 Sep 2018 03:44:34 +0000
Message-ID: <46450.c419779134@nixpkgs.nixlore.dev>
In-Reply-To: <46450@nixpkgs.nixlore.dev>
References: <46450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419779134
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not so much don't want as it doesn't work so disable it instead of failing to build :).

Historically musl wasn't compatible with malloc replacements, with 1.1.20 (days old) being first with support.

The build failure didn't look too bad but since I'm not sure it would work anyway seemed best to disable it.
