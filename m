From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 0.99.7 -> 0.99.8
Date: Sat, 29 Sep 2018 18:26:33 +0000
Message-ID: <47527.c425665956@nixpkgs.nixlore.dev>
In-Reply-To: <47527@nixpkgs.nixlore.dev>
References: <47527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47527#issuecomment-425665956
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right! Looking into where we could ask such a thing I found this on the mailing list: https://lists.freedesktop.org/archives/devkit-devel/2018-June/001829.html

Also I **think** this uses a specific tarball artifact that was uploaded for the tag, not the auto-generated tarballs gitlab can produce (which I believe is what has been problematic in the past as the generation can produce differences sometimes).  Please take a look at the thread and/or check that this seems about right-- agreed we want a stable URL here :).
