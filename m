From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd,dtools,dub: 2.079.0 -> 2.079.1
Date: Fri, 25 May 2018 06:28:12 +0000
Message-ID: <41008.c391955009@nixpkgs.nixlore.dev>
In-Reply-To: <41008@nixpkgs.nixlore.dev>
References: <41008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41008#issuecomment-391955009
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in 006c1b8d6555e82f724d5e9e989a8c845e68c185. 
The build error looks like some sort of sandboxing problem. No idea how that works on MacOS.
