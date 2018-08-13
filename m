From: "onetom" <onetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Mon, 13 Aug 2018 06:08:22 +0000
Message-ID: <44107.c412416917@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-412416917
X-GitHub-Login: onetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making names more intuitive helps newcomers to learn, understand and also memorize NixOS and Nixpkgs easier.

That's an important value proposition for such changes.

Attributes shouldn't be just removed or repurposed, of course.
The should still work, just deprecate them.
Deprecated code then can be removed from time to time (eg. with every or every other stable release).
