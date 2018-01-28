From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Sun, 28 Jan 2018 09:37:55 +0000
Message-ID: <34188.c361050073@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-361050073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am, but this
- is not maintained
- uses pypy2nix and can therfore not be included in Nixpkgs
- doesn't provide a NixOS module (it's possible to use it as the `package` for my module)
