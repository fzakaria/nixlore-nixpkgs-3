From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 18:11:40 +0000
Message-ID: <24537.c290937269@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537#issuecomment-290937269
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a better solution would be to fix `withPackages` to work correctly with namespace packages? Shouldn't the two `__init__.py` files have the same contents, so perhaps we can ignore collisions if the contents of the files don't differ?
