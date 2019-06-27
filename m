From: "bebehei" <bebehei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.12 base: Add patch to fix QTBUG-73459
Date: Thu, 27 Jun 2019 22:15:16 +0000
Message-ID: <63775.c506530913@nixpkgs.nixlore.dev>
In-Reply-To: <63775@nixpkgs.nixlore.dev>
References: <63775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63775#issuecomment-506530913
X-GitHub-Login: bebehei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a super annoying bug. Other distros have backported it before release of 5.12.4 (see [Arch](https://git.archlinux.org/svntogit/packages.git/commit/trunk?h=packages/qt5-base&id=6c919a6c8f6c0413b3d6f8222c5dd199dd2b48f2)) too.

I don't know yet the exact policies of NixOS backporting and I don't know, whether Qt 5.12.4 would get backported onto 19.03. But nevertheless after reading through the threads regarding the update of Qt 5.12, I guess it won't happen because of the required labor.
