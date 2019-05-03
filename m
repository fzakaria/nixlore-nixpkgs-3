From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Fri, 03 May 2019 13:57:31 +0000
Message-ID: <60539.c489104396@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-489104396
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed. I kept the configurations besides adding tests, so this should work for `web3-hs`.

Yes of course linking is better than process spawning. I just feels a little bit annoying that it require non-nix users to apply custom patch (`shared-libs-install.patch`), use custom cmake flag and rebuild `solc` themself. Anyway, thank you for answering my questions and all your efforts  :)
