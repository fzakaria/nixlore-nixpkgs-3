From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:21:48 +0000
Message-ID: <784.c21682676@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682676
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's quite usual not to have the tags on unix. They are most meaningful
> on
> platforms like windows, I think.

Well many of these programs aim for cross-platform support. So developers now say: I already support Mac, most Linux distros and windows, shall I support nixos? They probably wont support it. Boost is a major library and many programs use it.

Standard make is easy to get these different naming conventions in place, but for the likes of these modern day build systems such as cmake (becoming more prevalent) you immediately kill any boost+cmake combo.
