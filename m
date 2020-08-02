From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No validation for environment.gnome3.excludePackages
Date: Sun, 02 Aug 2020 09:02:15 +0000
Message-ID: <24667.c667648133@nixpkgs.nixlore.dev>
In-Reply-To: <24667@nixpkgs.nixlore.dev>
References: <24667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24667#issuecomment-667648133
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I ran into this when trying to get rid of gnome-terminal. Maybe we should just spit a warning when these packages are attempted to be excluded?
