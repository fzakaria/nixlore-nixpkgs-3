From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.0.14 -> 3.3.9 & fix build
Date: Sun, 01 Mar 2020 17:10:08 +0000
Message-ID: <81443.c593120096@nixpkgs.nixlore.dev>
In-Reply-To: <81443@nixpkgs.nixlore.dev>
References: <81443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81443#issuecomment-593120096
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on macOS 10.15 and it works! I left two questions in the review, however:

1. What is `build-use-chroot` and where is it documented?
2. What is `sandboxProfile` and where is it documented?

These may help me fix other macOS derivations.
