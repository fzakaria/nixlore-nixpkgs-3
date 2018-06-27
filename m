From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Wed, 27 Jun 2018 20:25:00 +0000
Message-ID: <42351.c400816959@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#issuecomment-400816959
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade to Qt 5.11 caused a lot of breakage due to the removal of `qt5_use_modules`. Maybe we can make an exception here, because [the alternative](https://github.com/NixOS/nixpkgs/commit/05fd6a0c87b8e2dab3a36982a0ea2f06938446d6) would also require a lot of rebuilds? I'd rather not have a broken system while waiting for a staging merge.
