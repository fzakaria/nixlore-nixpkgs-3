From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: fix keyboard/pointer grabbing bugs
Date: Thu, 03 Aug 2017 23:28:15 +0000
Message-ID: <27917.c320116583@nixpkgs.nixlore.dev>
In-Reply-To: <27917@nixpkgs.nixlore.dev>
References: <27917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27917#issuecomment-320116583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since these patches are not NixOS specific or security critical, should not we rather wait for an upstream fix? I see that one of the patches is already merged in pinentry master, the other one looks like a hack.

Alternately, [GTK 3 version](https://github.com/NixOS/nixpkgs/pull/27468) of pinentry might also be tried in the meanwhile.
