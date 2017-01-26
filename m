From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.5.5 -> 0.6.0 and extract src into JSON
Date: Thu, 26 Jan 2017 00:40:02 +0000
Message-ID: <21516.c275277797@nixpkgs.nixlore.dev>
In-Reply-To: <21516@nixpkgs.nixlore.dev>
References: <21516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21516#issuecomment-275277797
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try `<nixpkgs>` when it is the full checkout that happens to be in `$NIX_PATH`?

Yep, that works too. It just doesn't work if you're using the channel instead of a git checkout, since that's always going to live in /nix/store.
