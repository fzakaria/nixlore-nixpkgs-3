From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add share path to XDG_DATA_DIRS for citrix-receiver
Date: Fri, 30 Aug 2019 07:29:48 +0000
Message-ID: <67689.c526492206@nixpkgs.nixlore.dev>
In-Reply-To: <67689@nixpkgs.nixlore.dev>
References: <67689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67689#issuecomment-526492206
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, but if `citrix_receiver` is part of `environment.systemPackages` (and therefore the `/share` path from `citrix_receiver` is linked to `/run/current-system/sw/share`) it's part of `$XDG_DATA_DIRS`, right?

Or am I missing something? :)
