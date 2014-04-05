From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: Build the non-graphical version by default
Date: Sat, 05 Apr 2014 19:31:24 +0000
Message-ID: <2118.c39648505@nixpkgs.nixlore.dev>
In-Reply-To: <2118@nixpkgs.nixlore.dev>
References: <2118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2118#issuecomment-39648505
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `nix-env` take the non-graphical version by default? If so you should either have a `lowPrio` before the graphical version or give the graphical version a different `name` (like `nmap-graphical-${version}` or so)
