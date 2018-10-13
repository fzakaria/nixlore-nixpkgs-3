From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-cairo: 1.4.1 -> 1.10.0
Date: Sat, 13 Oct 2018 14:23:14 +0000
Message-ID: <48321.c429546187@nixpkgs.nixlore.dev>
In-Reply-To: <48321@nixpkgs.nixlore.dev>
References: <48321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48321#issuecomment-429546187
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox-review is good on nixos-18.09 :
```shell
Result in /tmp/nox-review-6_nuc6s3
total 8
lrwxrwxrwx 1 demo users 71 13 oct.  15:51 result -> /nix/store/0ganxjygixf11fp1x99wapiiiagwkfqr-guile-gnome-platform-2.16.4
lrwxrwxrwx 1 demo users 62 13 oct.  15:51 result-2 -> /nix/store/ddkhszjxi68crbcbwv6h7wy3192gxklr-guile-cairo-1.10.0
```

@vyp once this gets merged `guile-gnome` could be updated to 2.16.**5** with Guile 2.2 support
