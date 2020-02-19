From: "truls" <truls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: findutils tests fails
Date: Wed, 19 Feb 2020 22:29:18 +0000
Message-ID: <80352.c588505997@nixpkgs.nixlore.dev>
In-Reply-To: <80352@nixpkgs.nixlore.dev>
References: <80352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80352#issuecomment-588505997
X-GitHub-Login: truls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

findutils maintainer believes the failing test uncovers a real issue with the glibc 2.30/kernel 2.6.32 combination. Looking at the glibc README, it seems glibc 2.30 officially requires kernel >= 3.2, so maybe it doesn't make a lot of sense to add patches to work around an unsupported configuration.
