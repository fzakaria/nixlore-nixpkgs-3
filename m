From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update quicklisp packages
Date: Fri, 11 Aug 2017 16:14:09 +0000
Message-ID: <27829.c321855347@nixpkgs.nixlore.dev>
In-Reply-To: <27829@nixpkgs.nixlore.dev>
References: <27829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27829#issuecomment-321855347
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just giving a status update. I’m still working on this. I’m now trying to build packages in isolation and tracking which packages quicklisp installs (like 7c6f434c recommended), but some packages aren’t building. It looks like quicklisp’s handler-case that catches missing dependencies isn’t being respected. Still trying to figure it out.
