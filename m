From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Wed, 06 Sep 2017 08:27:18 +0000
Message-ID: <27209.c327413102@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-327413102
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the entire Haskell infrastructure is essentially broken in `master`, I've pushed a revert in 89f5d52cf44baec14a7f542a605243777b16e7a5 so that we can fix these remaining issues properly without undue time pressure. There's `ghcWithPackages` to worry about, and then there's `ghcWithHoogle`, too, which I reckon will be broken as well.
