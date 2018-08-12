From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetchpatch fails for URLs with colons (invalid character in name)
Date: Sun, 12 Aug 2018 20:48:39 +0000
Message-ID: <44949.c412370787@nixpkgs.nixlore.dev>
In-Reply-To: <44949@nixpkgs.nixlore.dev>
References: <44949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44949#issuecomment-412370787
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nevermind, it looks like `fetchpatch` supports a `name` parameter to override the name in this case. Seems fine with an added `name = "qemu-pa-2.12.patch";`.
