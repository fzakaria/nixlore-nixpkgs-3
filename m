From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2048-in-terminal: 2015-01-15 -> 2017-11-29
Date: Tue, 16 Jan 2018 13:28:41 +0000
Message-ID: <33846.c357959525@nixpkgs.nixlore.dev>
In-Reply-To: <33846@nixpkgs.nixlore.dev>
References: <33846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33846#issuecomment-357959525
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you keep `"2048-in-terminal"` as the name and optionally add `_2048-in-terminal` alias?

> I still don't know how to properly escape it.

Currently IDs just can't begin with digits, the only way to access it is as a string attribute of the package set. (Note that `nix-env -iA` treats its argument as a string attribute.)
