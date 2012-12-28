From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow /niximpure/impure.sh impurity, only for users wanting it
Date: Fri, 28 Dec 2012 09:31:37 +0000
Message-ID: <229.c11728377@nixpkgs.nixlore.dev>
In-Reply-To: <229@nixpkgs.nixlore.dev>
References: <229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229#issuecomment-11728377
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we can revert it. But notice that this change isn't enabled at all for users that don't desire it. It requires explicit enabling through 'platform'.

Eelco, I thought that a better naming would be "stdenvImpure" instead of "nixImpure". And we could use /impure instead. That's more concise, and takes out the word 'nix'.
