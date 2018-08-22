From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subberthehut: init at 20
Date: Wed, 22 Aug 2018 21:03:39 +0000
Message-ID: <45366.c415179145@nixpkgs.nixlore.dev>
In-Reply-To: <45366@nixpkgs.nixlore.dev>
References: <45366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45366#issuecomment-415179145
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try to add `nghttp2` to `buildInputs` to fix the Darwin failure.
