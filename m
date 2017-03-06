From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: use boost 160
Date: Mon, 06 Mar 2017 13:15:55 +0000
Message-ID: <23489.c284392818@nixpkgs.nixlore.dev>
In-Reply-To: <23489@nixpkgs.nixlore.dev>
References: <23489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23489#issuecomment-284392818
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed compilation problem, problem was that cgal needed to be compiled with boost160. However I can't properly test the binary right now because https://github.com/NixOS/nixpkgs/issues/9415.
