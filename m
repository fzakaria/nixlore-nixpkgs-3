From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark more unfree licenses as unfree.
Date: Wed, 27 Jun 2018 11:51:32 +0000
Message-ID: <42531.c400644756@nixpkgs.nixlore.dev>
In-Reply-To: <42531@nixpkgs.nixlore.dev>
References: <42531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42531#issuecomment-400644756
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that redistributable firmware is also firmware, which also affects many users' willingness to compromise.

And missing firmware is exactly the situation that breaks WiFi (and newcomers might want to read an explanation online), so _we_ are more willing to compromise.

As long as we don't have an unfree but redistributable package with the build not dominated by unpacking, we can probably mark unfree non-firmware stuff unfree and let the endpoint machines unpack the icon themes.
