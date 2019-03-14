From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Thu, 14 Mar 2019 17:59:06 +0000
Message-ID: <57452.c472990505@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-472990505
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThibautMarty Wow. I did not realize there were so many 3d models available. Then, of course, this should be optional. Perhaps it would also make sense to set `preferLocalBuild = true;` so that Hydra doesn't put these huge files into the binary cache.

But you do agree on removing the version without libraries? Even if you work with with only custom component schematics you still likely may need the standard ones once in a while.
