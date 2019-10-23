From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 1.8.9 -> 1.8.13, range-v3: 0.5.0 -> 0.9.1
Date: Wed, 23 Oct 2019 19:15:37 +0000
Message-ID: <70414.c545594818@nixpkgs.nixlore.dev>
In-Reply-To: <70414@nixpkgs.nixlore.dev>
References: <70414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70414#issuecomment-545594818
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d-goldin sorry, I forgot to reply :o

Usually we mainly backport security updates, but there are sometimes other reasons. I just had a look at the documentation, but the relevant section is pretty short: [Stable release branches](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches). If there's a good reason we can consider backporting some updates, but usually that would defy the purpose of the stable branch.

If you want a more recent version it might be best to use `tdeskop` from another channel like `nixos-unstable` (unfortunately this will require more storage for the dependencies, but overriding the derivation would result in long compilation times).
