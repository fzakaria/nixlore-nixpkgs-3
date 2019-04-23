From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.converge: optimise
Date: Tue, 23 Apr 2019 22:57:13 +0000
Message-ID: <59777.c486004170@nixpkgs.nixlore.dev>
In-Reply-To: <59777@nixpkgs.nixlore.dev>
References: <59777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59777#issuecomment-486004170
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the use case for `converge`?

https://github.com/NixOS/nixpkgs/commit/67b1265fb3d38ead5a57fee838405a2d997777c2#diff-10fc6e70aec47edd191208687e4839b2

tl;dr, it's used for recursively resolving dependencies. It's a primitive that things like closePropagation could be implemented on top of.
