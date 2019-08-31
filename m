From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssh: 7.9p1 -> 8.1p1
Date: Sat, 31 Aug 2019 02:05:55 +0000
Message-ID: <59806.c526791023@nixpkgs.nixlore.dev>
In-Reply-To: <59806@nixpkgs.nixlore.dev>
References: <59806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59806#issuecomment-526791023
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposal for `hpnSupport`, after reading logs of [IRC discussion in #nixos-security](https://logs.nix.samueldr.com/nixos-security/2019-08-08#1565278628-1565293359;hpn) and talking to @flokli: We set `meta.broken = hpnSupport` for now, and watch who screams about it breaking. This is easy to revert, and gives a clear signal about our willingness to support the (unmaintained) HPN patches. If that goes well, before releasing 19.09, we remove the `hpnSupport` argument. The latter should go on the list of tasks to cover before we cut the release.
