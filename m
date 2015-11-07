From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: srtp crashes chromium 46.0.2490.71 (latest unstable)
Date: Sat, 07 Nov 2015 13:35:18 +0000
Message-ID: <10555.c154704963@nixpkgs.nixlore.dev>
In-Reply-To: <10555@nixpkgs.nixlore.dev>
References: <10555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10555#issuecomment-154704963
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If https://github.com/iridium-browser/iridium-browser/issues/52 is indeed our issue, then the problem is that we don't have OpenSSL enabled.

Looks like it was disabled by 8b4fae76b37d682ef3c5941429a5bdbe3540ae1f and replaced by NSS. @aszlig, do you want to comment on whether re-enabling is a good idea?
