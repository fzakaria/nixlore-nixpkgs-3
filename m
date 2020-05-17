From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Sun, 17 May 2020 13:59:45 +0000
Message-ID: <87979.c629803182@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-629803182
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is the intention to restrict this to stuff from `sway/contrib/`?
in that case, having it be `sway.contrib` makes that very clear.
if not, calling it `contrib` could stop people from adding to it and i'd go with `swayUtils` (no name confict with camelCase)
