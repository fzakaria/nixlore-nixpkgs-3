From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 05 May 2020 11:19:02 +0000
Message-ID: <85169.c623995664@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-623995664
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to figure out how to build Inkscape without the GUI (I am not sure it's even possible), so I went ahead and kept the 0.x version as `inkscape_0`. I also replaced all dependencies with this new package, hopefully fixing all build breakages.
