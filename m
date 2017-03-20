From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 11:28:43 +0000
Message-ID: <24115.c287734283@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-287734283
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run http://howoldis.herokuapp.com/ that will one day gain ability for history (once https://github.com/NixOS/nixos-channel-scripts/pull/11 is merged).

I bump once I need some new software and then test everything works. This does exclude you from security updates though.

You can also use https://github.com/NixOS/nixpkgs-channels/tree/nixos-16.09-small for github access.

If neither S3 or Github are fast enough, you might be hitting an old bug, what's your nixpkgs version that you're using?
