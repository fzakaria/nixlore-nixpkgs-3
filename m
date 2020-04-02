From: "alevy" <alevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: 4.0.0 -> 5.0.0
Date: Thu, 02 Apr 2020 02:49:35 +0000
Message-ID: <84067.c607591498@nixpkgs.nixlore.dev>
In-Reply-To: <84067@nixpkgs.nixlore.dev>
References: <84067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84067#issuecomment-607591498
X-GitHub-Login: alevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I was not able to run `nix path-info -S` without an error (I'm sure I'm invoking it incorrectly), and  `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` dropped me into a nix-shell with a bunch of files I didn't know how to make left and right of.

I'm happy to try to complete these tests, but just wasn't able to find documentation on them
