From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: 3.3.4 -> 3.3.5
Date: Tue, 19 Jul 2016 19:46:49 +0000
Message-ID: <17112.c233744529@nixpkgs.nixlore.dev>
In-Reply-To: <17112@nixpkgs.nixlore.dev>
References: <17112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17112#issuecomment-233744529
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon  right, since various software is affected, it's indeed a good goal to have others benefit from this.  Still, as robust as fftw generally is, updating a complete distro to some _random_ git  without wider testing still does not strike me as a good idea. Then again NixOS doesn't work like this, does it?

We do include https://github.com/FFTW/fftw3/commit/119aa4c4a89 with Ardour-4.7 bundles and that's holding up fine in the last 6 months since release (tested with nightlies since late Nov'15).

Anyway an upstream release would be great!
