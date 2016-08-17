From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone does not build
Date: Wed, 17 Aug 2016 08:32:12 +0000
Message-ID: <17793.c240347883@nixpkgs.nixlore.dev>
In-Reply-To: <17793@nixpkgs.nixlore.dev>
References: <17793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17793#issuecomment-240347883
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping linphone to 3.9.1 and belle-sip to 1.4.2, using mbedtls 1.3.17 with linphone, I can get it to build.

When running linphone and trying to open the Preferences window, it crashes saying “trace trap” on the command line. I suppose a somewhat broken linphone is better than no linphone at all, though?
