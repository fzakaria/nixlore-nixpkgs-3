From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: 2016-04-15 -> 2016-07-15
Date: Sun, 17 Jul 2016 22:15:07 +0000
Message-ID: <17051.c233207357@nixpkgs.nixlore.dev>
In-Reply-To: <17051@nixpkgs.nixlore.dev>
References: <17051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17051#issuecomment-233207357
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update: I conditioned the selinux support on linux. Would acl be a problem in other platforms? It's described as a standard POSIX feature...

Edit: acl is listed as linux only... So I'll condition it on linux I guess.
