From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix #16243
Date: Wed, 15 Jun 2016 18:50:20 +0000
Message-ID: <16245.c226283699@nixpkgs.nixlore.dev>
In-Reply-To: <16245@nixpkgs.nixlore.dev>
References: <16245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16245#issuecomment-226283699
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh you're right, we should remove https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/catch_conflicts.py#L12 and do the same for pip and setuptools now.
