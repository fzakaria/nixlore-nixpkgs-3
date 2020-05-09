From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sat, 09 May 2020 12:56:51 +0000
Message-ID: <84232.c626172214@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-626172214
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, new day, new ideas. I'm still making another test build, but could it be just dismissing the qtbase-qtpluginpath.patch needed in 5.12 is what's causing trouble? I assume it was removed for the 5.14 derivation because it failed to apply.

I'm studying up the relevant file to understand how to update the patch, and meanwhile I'm building 5.12 _without_ that patch to see if it behaves like 5.14 does now.
