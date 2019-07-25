From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.qt5.qtbase fails to build
Date: Thu, 25 Jul 2019 14:12:51 +0000
Message-ID: <63829.c515060147@nixpkgs.nixlore.dev>
In-Reply-To: <63829@nixpkgs.nixlore.dev>
References: <63829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63829#issuecomment-515060147
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might solve on symptom of the problem but not the root cause.
If I try to build wine on my x64 machine it wants to build some version of `qtbase` and that fails. Even with vcunat's patch it doesn't build.
