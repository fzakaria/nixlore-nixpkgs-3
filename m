From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quazip: 0.7.3 -> 0.7.6
Date: Mon, 22 Apr 2019 22:34:38 +0000
Message-ID: <59631.r229280202@nixpkgs.nixlore.dev>
In-Reply-To: <59631@nixpkgs.nixlore.dev>
References: <59631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59631#pullrequestreview-229280202
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested packages that depend on quazip:

* `nomacs` - compiles, run, and can open a zip file containing a PNG image.
* `qmapshack` - compiles and runs. I'm not familiar enough with this software to know what to do to exercise quazip.
* `teamspeak_client` - compiles and runs. I'm not familiar enough with this software to know what to do to exercise quazip.

`screencloud` and `tomahawk` fail to evaluate due to broken packages. I think this is probably good to merge.
