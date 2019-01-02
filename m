From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: 4.2.0 -> 4.2.1
Date: Wed, 02 Jan 2019 21:00:30 +0000
Message-ID: <53194.c450983441@nixpkgs.nixlore.dev>
In-Reply-To: <53194@nixpkgs.nixlore.dev>
References: <53194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53194#issuecomment-450983441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the [last automated update](https://github.com/NixOS/nixpkgs/pull/49955), it was missed that intltool is no longer necessary and that tests are fixed: https://quodlibet.readthedocs.io/en/latest/changelog.html#staffed-by-the-living

I also needed to remove replaygain test for variants without gst.
