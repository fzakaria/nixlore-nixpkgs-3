From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Fri, 11 Dec 2026 03:34:22 +0000
Message-ID: <591174.rc4882732178@nixpkgs.nixlore.dev>
In-Reply-To: <591174.rc4878342234@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.rc4878342234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4882732178
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211033422.DbsTgr6uZzAXg9m22CuBhQZNevdQ6YNTVIfBCJ8wyCU@z>

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix

I can convinced either way. I would assume the idea is that debug overrides it. Meaning if you had the verbose flag, you *can* still enable the debug flag. Xor assertion would mean we get an error in evaluation over just superseding the verbose flag.
