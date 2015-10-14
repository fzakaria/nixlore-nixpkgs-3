From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Wed, 14 Oct 2015 10:35:15 +0000
Message-ID: <10351.c148008122@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-148008122
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That probably explains why one of the calls to `wrapGAppsHook` "moved" as explained in https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147414633 but not sure why it's still there twice.
