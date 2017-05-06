From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox sync module broken (fails to build)
Date: Sat, 06 May 2017 07:46:13 +0000
Message-ID: <25530.c299622815@nixpkgs.nixlore.dev>
In-Reply-To: <25530@nixpkgs.nixlore.dev>
References: <25530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25530#issuecomment-299622815
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried just removing requests and replacing all references to it with requests2. This allowed the sync server to build, but it still doesn't start. In addition, it seems to be very out of date, and the current service runs on Node and not python. I'm guessing the appropriate course of action would be simply to remove the packages completely?
