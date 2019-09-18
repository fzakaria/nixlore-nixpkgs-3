From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Wed, 18 Sep 2019 10:33:32 +0000
Message-ID: <68820.c532625893@nixpkgs.nixlore.dev>
In-Reply-To: <68820@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#issuecomment-532625893
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the third one might be the best one but adding this much packages to node-packages might be an issue.

I tried to do this locally, it wasn't hard to add it to the global `nodePackages` set, but I can't figure out how to override the generated package (to build the font) without breaking the build. I'm in favor of keeping the generated file until someone complains, because at least it works.
