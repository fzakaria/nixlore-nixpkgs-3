From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DOC: update naming of packages
Date: Thu, 28 Jul 2016 09:07:32 +0000
Message-ID: <17331.c235840960@nixpkgs.nixlore.dev>
In-Reply-To: <17331@nixpkgs.nixlore.dev>
References: <17331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17331#issuecomment-235840960
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not sure about dropping the lowercase rule. For predictability, it's nice to know that a package is called `firefox` and not `Firefox` (so doing `nix-env -i firefox` will just work).
