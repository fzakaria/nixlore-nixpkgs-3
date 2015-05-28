From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azul-zulu: New package
Date: Thu, 28 May 2015 20:26:34 +0000
Message-ID: <8041.c106586175@nixpkgs.nixlore.dev>
In-Reply-To: <8041@nixpkgs.nixlore.dev>
References: <8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8041#issuecomment-106586175
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few reasons I think Zulu might be worth supporting:
1. I believe "certified build" refers to the fact that the binaries distributed by Azul have passed the [TCKs](http://en.wikipedia.org/wiki/Technology_Compatibility_Kit) (and more), for all platforms. This is not true for any 3rd party OpenJDK-source based distributions, and even IcedTea have only passed TCKs for Fedora and RHEL.
2. Azul is an alternative to Oracle for an OpenJDK based JVM with commercial support.
3. Azul are quick to respond to upstream releases/critical updates and typically release same day as Oracle and way before IcedTea and friends. They also provide [release documentation](https://support.azulsystems.com/hc/communities/public/questions/202790844-What-is-new-in-Zulu-8-7-) which is no small feat for a OpenJDK based project.
