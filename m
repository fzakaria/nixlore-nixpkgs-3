From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Sat, 24 Sep 2016 12:29:30 +0000
Message-ID: <16779.c249362398@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-249362398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: it's very unlikely that **I** could manage to improve the situation before 16.09. It's a bit unfortunate situation, as it breaks one of the best nixpkgs features, and lib*GL* and wayland are getting into more closures over time.

We might downgrade the version of wayland for now (for mesa at least) to work around this, though I don't know for sure it would really be an improvement overall.
