From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03]: python38Packages.uvloop: enable build
Date: Sat, 04 Apr 2020 16:27:08 +0000
Message-ID: <84224.c609053439@nixpkgs.nixlore.dev>
In-Reply-To: <84224@nixpkgs.nixlore.dev>
References: <84224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84224#issuecomment-609053439
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, backporting #80595 would cause a rebuild of everything that depends on python.
