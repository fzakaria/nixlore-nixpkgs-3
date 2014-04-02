From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Wed, 02 Apr 2014 13:12:05 +0000
Message-ID: <1840.c39327816@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39327816
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Grsecurity: what affects most packages is _only_ the pax-marking phase, but that has no impact when running regular kernels.
- GNOME-3: see #1901, it's included.
