From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix regression in NixOS after update to 11.2
Date: Thu, 21 Feb 2019 17:25:24 +0000
Message-ID: <56146.c466088705@nixpkgs.nixlore.dev>
In-Reply-To: <56146@nixpkgs.nixlore.dev>
References: <56146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56146#issuecomment-466088705
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also unfortunate that there were 5 days, when people on "unstable" could already use 11.2 state dir. Probably even more, as these changes are not propagated instantly to `nixos-unstable`.

@ryantm I assume bot won't update "11.1" to "11.3" when 11.3 comes out, right?
