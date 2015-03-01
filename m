From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add scrolls game (unfree)
Date: Sun, 01 Mar 2015 15:24:14 +0000
Message-ID: <6456.c76601337@nixpkgs.nixlore.dev>
In-Reply-To: <6456@nixpkgs.nixlore.dev>
References: <6456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6456#issuecomment-76601337
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems while building in 14.12 the $NIX_GCC is set, but in the master is not.

So I need to change the $NIX_GCC to $NIX_CC .

Should I fix the docs or I am missing something.
