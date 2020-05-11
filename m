From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscrypt-wrapper: use dnscrypt-proxy1
Date: Mon, 11 May 2020 13:50:56 +0000
Message-ID: <85900.c626714287@nixpkgs.nixlore.dev>
In-Reply-To: <85900@nixpkgs.nixlore.dev>
References: <85900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85900#issuecomment-626714287
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huuuh. I'm also not a fan of introducing a package with known security issues, even if it's just used in a localhost context.

@rnhmjoj Has there been any discussion with upstream about why https://github.com/DNSCrypt/dnscrypt-proxy/commit/519af2e5323d739b26555ff076f19a4b4c290a0a#diff-882438215b589ae5bb3f1b4ab0f2f512 has happened?

Maybe you could explain your usecase, and there's another way, instead of using an unmaintained older package version.
