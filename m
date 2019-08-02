From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: fix errant references when cross-compiling
Date: Fri, 02 Aug 2019 02:37:02 +0000
Message-ID: <65761.c517525137@nixpkgs.nixlore.dev>
In-Reply-To: <65761@nixpkgs.nixlore.dev>
References: <65761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65761#issuecomment-517525137
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need some special case for the Darwin bootstrap perl. I'm not sure what package provides `pwd` in that case.
