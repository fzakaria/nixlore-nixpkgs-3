From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.attr.out contains no libraries
Date: Thu, 13 Dec 2018 03:00:06 +0000
Message-ID: <51923.c446825526@nixpkgs.nixlore.dev>
In-Reply-To: <51923@nixpkgs.nixlore.dev>
References: <51923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51923#issuecomment-446825526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should try bumping it to v2.4.48. I think they switched to autotools there. The installTargets/configureFlags should no longer be needed.
