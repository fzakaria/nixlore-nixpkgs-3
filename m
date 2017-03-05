From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt icons do not appear
Date: Sun, 05 Mar 2017 21:23:07 +0000
Message-ID: <17964.c284263901@nixpkgs.nixlore.dev>
In-Reply-To: <17964@nixpkgs.nixlore.dev>
References: <17964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17964#issuecomment-284263901
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz: Still an issue? I have icons in master, release-17.03 and release-16.09.

My NixOS system is on master, so I ran the program like ```nix-build -A openshot-qt && ./result/bin/openshot-qt``` from my nixpkgs tree. Hoping it doesn't pick up a lot of stuff from my system/user profiles.
