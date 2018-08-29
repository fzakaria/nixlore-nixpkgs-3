From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Wed, 29 Aug 2018 14:05:16 +0000
Message-ID: <45385.c416966008@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385#issuecomment-416966008
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken `systemd-cryptsetup-generator`, which can't find `libcryptsetup`, probably because `${cryptsetup}/lib/pkgconfig` is now missing. Any ideas as to why?
