From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] dovecot mailbox quoteing
Date: Fri, 09 Feb 2018 12:29:57 +0000
Message-ID: <34760.c364421084@nixpkgs.nixlore.dev>
In-Reply-To: <34760@nixpkgs.nixlore.dev>
References: <34760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34760#issuecomment-364421084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. But there's no need for `escapeNixString`.
I don't know when `builtins.match` became available in Nix and if 17.09 is guaranteed to work with certain versions of Nix.
