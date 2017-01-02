From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Lv2libs
Date: Mon, 02 Jan 2017 22:16:12 +0000
Message-ID: <20037.c270026004@nixpkgs.nixlore.dev>
In-Reply-To: <20037@nixpkgs.nixlore.dev>
References: <20037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20037#issuecomment-270026004
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine, it just needs to be rebased. You can ignore Travis. Travis runs `nox-review`, either your packages require ghc in some dependency, or ghc is affected by these changes.
