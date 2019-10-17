From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po4a build stuck in busyloop with services.sssd.enable
Date: Thu, 17 Oct 2019 21:10:58 +0000
Message-ID: <71296.c543363469@nixpkgs.nixlore.dev>
In-Reply-To: <71296@nixpkgs.nixlore.dev>
References: <71296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71296#issuecomment-543363469
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have exactly the same problem on `19.09` due to `autofs` being enabled on my system (which has  `sssd` as a build dependency).

Based on a command i see in ps it is exactly the same version of po4a: `perl po4a --previous --no-translations --msgid-bugs-address devel@lists.po4a.org --package-name po4a --package-version 0.55 po/pod.cfg`
