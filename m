From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Tue, 05 Mar 2019 08:38:15 +0000
Message-ID: <56486.c469589784@nixpkgs.nixlore.dev>
In-Reply-To: <56486@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#issuecomment-469589784
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added a `meta` to the wrapped version of `qgis`.

As far as I can see, their `meta` content is identical. So should one inherit the `meta` attribute of the other instead of repeating everything?
