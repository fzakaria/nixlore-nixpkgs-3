From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: fix cross compilation after switch to gcc 7
Date: Mon, 19 Feb 2018 05:07:01 +0000
Message-ID: <35091.c366589913@nixpkgs.nixlore.dev>
In-Reply-To: <35091@nixpkgs.nixlore.dev>
References: <35091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35091#issuecomment-366589913
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait buildPackages is wrong in most circumstances anyway, nevermind.  Want nativeBuildInputs but no package set for that :(.
