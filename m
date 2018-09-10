From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: don't use jemalloc w/musl
Date: Mon, 10 Sep 2018 13:05:06 +0000
Message-ID: <46450.c419904846@nixpkgs.nixlore.dev>
In-Reply-To: <46450@nixpkgs.nixlore.dev>
References: <46450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419904846
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Since 1.1.20 is already merged, would you revert this if it is not necessary? (Actually older musls can be used with external allocators as long as they are built without the internal one.)
