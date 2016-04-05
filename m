From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-only packages in nixpkgs
Date: Tue, 05 Apr 2016 08:00:05 +0000
Message-ID: <13402.c205709862@nixpkgs.nixlore.dev>
In-Reply-To: <13402@nixpkgs.nixlore.dev>
References: <13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13402#issuecomment-205709862
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this approach doesn't feel right. I see no reason why a package in Nixpkgs should work on NixOS only. If such a package exists, then it seems much better to document the proper settings and/or to parameterize the build expression so that proper defaults can be built-in.
