From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:28:49 +0000
Message-ID: <784.c21682744@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682744
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Jul 28, 2013 at 05:21:49AM -0700, Stewart Mackenzie wrote:

> > It's quite usual not to have the tags on unix. They are most meaningful
> > on
> > platforms like windows, I think.
> 
> Well many of these programs aim for cross-platform support. So developers now say: I already support Mac, most Linux distros and windows, shall I support nixos? They probably wont support it. Boost is a major library and many programs use it.
> 
> Standard make is easy to get these different naming conventions in place, but for the likes of these modern day build systems such as cmake (becoming more prevalent) you immediately kill any boost+cmake combo.

Do you mean that boost+cmake doesn't work in nixpkgs? We have dozens of cmake
programs finding boost just fine, since many years.
