From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-SDL for Android
Date: Wed, 27 Feb 2019 15:45:25 +0000
Message-ID: <56120.c467913539@nixpkgs.nixlore.dev>
In-Reply-To: <56120@nixpkgs.nixlore.dev>
References: <56120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56120#issuecomment-467913539
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, #56197 got merged (to `staging`) so I am no longer stuck with `libiconv`, but at `libgmp`. This is of course independent of SDL, so I reported it separately at #56493, which this issue is now blocked on.
