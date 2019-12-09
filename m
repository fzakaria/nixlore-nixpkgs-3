From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 21:58:38 +0000
Message-ID: <75328.c563459234@nixpkgs.nixlore.dev>
In-Reply-To: <75328@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#issuecomment-563459234
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove `MOZ_LEGACY_PROFILES`
* remove `MOZ_ALLOW_DOWNGRADE`

(on the advice of upstream maintainers)
