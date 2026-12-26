From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Sat, 26 Dec 2026 19:11:15 +0000
Message-ID: <607723.c8101058132@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723#issuecomment-8101058132
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226191115.wbsK2s7pfq8am4vilVbj9deauNqsXMbUdOuTDb4gHgI@z>

Well I guess you are right about `lib.systems`. An inclusion list is much safer and simpler. Please see the updated PR.
