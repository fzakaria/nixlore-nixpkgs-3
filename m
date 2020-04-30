From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr, imlbase: unbreak on macOS
Date: Thu, 30 Apr 2020 08:37:22 +0000
Message-ID: <86329.c621696131@nixpkgs.nixlore.dev>
In-Reply-To: <86329@nixpkgs.nixlore.dev>
References: <86329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86329#issuecomment-621696131
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the breakage only was introduced in https://github.com/NixOS/nixpkgs/pull/86085, and fixing it by using cmake as proposed in #86241 is much cleaner.

We shouldn't complicate merging master back into staging more than necessary - the fixes should probably land in https://github.com/NixOS/nixpkgs/pull/86330 soon.
