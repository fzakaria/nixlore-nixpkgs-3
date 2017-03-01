From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Wed, 01 Mar 2017 14:01:19 +0000
Message-ID: <23282.c283347273@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-283347273
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get it now: I suppose it isn't recalculating what the depsha SHOULD be, but instead simply finds it already present, and skips the calculation?
