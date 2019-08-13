From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Tue, 13 Aug 2019 06:34:18 +0000
Message-ID: <66444.c520707809@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-520707809
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace the patch comes straight from https://github.com/AdoptOpenJDK/IcedTea-Web/pull/346 (i.e. https://patch-diff.githubusercontent.com/raw/AdoptOpenJDK/IcedTea-Web/pull/346.patch)

The binary blobs are

- `tests/netx/unit/net/sourceforge/jnlp/runtime/j1.jar`
- `tests/netx/unit/net/sourceforge/jnlp/runtime/jar03_dotdotN1.jar`

They are used in tests, the Changelog in the diff has some more information.  I don't think that the nix package has ever run all tests, so I think it should be OK to not have them in the scope of this PR.

Looking forward to hearing from you.

Thanks
