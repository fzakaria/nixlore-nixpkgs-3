From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Raspberry-Pi stdenvLinux support
Date: Sat, 29 Dec 2012 11:32:59 +0000
Message-ID: <234.c11751700@nixpkgs.nixlore.dev>
In-Reply-To: <234@nixpkgs.nixlore.dev>
References: <234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234#issuecomment-11751700
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That previous attempt didn't have glibc built with hardfp, although the final stdenv gcc had hardfp. Now I'm testing a8dedfc1d02545641f500f11be2d8c13ff845703
