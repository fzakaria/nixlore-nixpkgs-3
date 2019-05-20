From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compton: 0.1_beta2.5 -> 6.2
Date: Mon, 20 May 2019 16:49:09 +0000
Message-ID: <61681.c494066345@nixpkgs.nixlore.dev>
In-Reply-To: <61681@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681#issuecomment-494066345
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that seems reasonable.
I checked that the new derivation is exactly the same as the previous `compton-git` - only `pname` is different. With that at its old value it doesn't rebuild.
