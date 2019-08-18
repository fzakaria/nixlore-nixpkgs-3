From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: allow routes to overlap with other routes
Date: Sun, 18 Aug 2019 13:48:27 +0000
Message-ID: <66689.c522323721@nixpkgs.nixlore.dev>
In-Reply-To: <66689@nixpkgs.nixlore.dev>
References: <66689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66689#issuecomment-522323721
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not so sure this is a good idea. With  63190540a894548249ff7550b964b2fbc709ef8b we started replacing routes instead of adding them. Neither are perfect but we might want to get some insights from @aristidb on this.
