From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Fri, 30 Mar 2018 18:38:56 +0000
Message-ID: <36453.c377592795@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-377592795
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's this "problem" for fixed-output derivations. The hash didn't change, so it isn't re-attempted.

Luckily, that particular case was solved by an auto-bump from ryantm's script in the meantime...
