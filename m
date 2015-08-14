From: "unjordy" <unjordy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 3.1.0 -> 3.1.7 with ehmry's service module and bug fixes
Date: Fri, 14 Aug 2015 08:33:53 +0000
Message-ID: <9245.c131024918@nixpkgs.nixlore.dev>
In-Reply-To: <9245@nixpkgs.nixlore.dev>
References: <9245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9245#issuecomment-131024918
X-GitHub-Login: unjordy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem at all! The hard work was all yours - it just needed a little polish and updating.

That Travis CI error is looking strange to me, though. It seems like the build system can't find OpenSSL des.h... Unless that's a known quirk or similar, I may have to play with this patch a little more.
