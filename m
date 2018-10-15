From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `signal-desktop` unstable version has expired
Date: Mon, 15 Oct 2018 20:22:19 +0000
Message-ID: <48436.c429999424@nixpkgs.nixlore.dev>
In-Reply-To: <48436@nixpkgs.nixlore.dev>
References: <48436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48436#issuecomment-429999424
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak Can you check which version of Signal-Desktop is in your `PATH`, e.g. with `readlink -f $(which signal-desktop)`? I didn't notice any problems on `18.09` and `nixos-unstable` but the version from `18.03` is too old and I get the message you've mentioned (I'll backport the version from `nixos-unstable` to `18.03` in case anyone still needs it).

PS: Sorry for the delay, I couldn't test it on my laptop.
