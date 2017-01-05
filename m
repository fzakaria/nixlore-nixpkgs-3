From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: allow gtk-free builds
Date: Thu, 05 Jan 2017 06:59:38 +0000
Message-ID: <21658.c270577320@nixpkgs.nixlore.dev>
In-Reply-To: <21658@nixpkgs.nixlore.dev>
References: <21658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21658#issuecomment-270577320
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if everything built, it's a pretty big pair of dependencies to pull in if you don't need that functionality (I use `mu` almost exclusively through emacs, for example). I think the flag is the right thing, and I am fine with having it default to `stdenv.isLinux` if that seems reasonable.
