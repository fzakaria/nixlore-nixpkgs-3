From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.XMLParser fails to cross-compile
Date: Mon, 12 Mar 2018 00:23:22 +0000
Message-ID: <36675.c372163196@nixpkgs.nixlore.dev>
In-Reply-To: <36675@nixpkgs.nixlore.dev>
References: <36675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36675#issuecomment-372163196
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit hesitant to revert an unambiguous if partial improvement for the pure true cross-country case, but I don't want to gratuitously break things, even inherently impure/unsupported things like binfmt for cross. Do you have any thoughts on how you can fit your needs without requiring us to solve all binfmt-capable cases at once?
