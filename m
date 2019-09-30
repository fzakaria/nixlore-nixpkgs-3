From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Softmaker Office and FreeOffice
Date: Mon, 30 Sep 2019 15:05:12 +0000
Message-ID: <67775.c536604759@nixpkgs.nixlore.dev>
In-Reply-To: <67775@nixpkgs.nixlore.dev>
References: <67775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67775#issuecomment-536604759
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough! I was a bit worried about the closure size (and thus leading to a lot of duplicated packages between 19.09 and unstable), but the closure of Softmaker/FreeOffice is actually quite lean (mostly  glibc, libstdc++, and X11 libs).
