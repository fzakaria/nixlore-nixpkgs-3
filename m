From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs tests not running because the compiler version check is nonsensical
Date: Sun, 19 May 2019 19:52:16 +0000
Message-ID: <61710.c493786423@nixpkgs.nixlore.dev>
In-Reply-To: <61710@nixpkgs.nixlore.dev>
References: <61710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61710#issuecomment-493786423
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should definitely make this more explicit but in my experience very few tests actually work in ghcjs. I think disabling them makes sense and is similar to how we disable test on cross compilation.
