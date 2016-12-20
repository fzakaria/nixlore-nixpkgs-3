From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove uses of gzip that might capture build time
Date: Tue, 20 Dec 2016 15:21:59 +0000
Message-ID: <21306.c268270162@nixpkgs.nixlore.dev>
In-Reply-To: <21306@nixpkgs.nixlore.dev>
References: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306#issuecomment-268270162
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Unfortunately, the gzip manpage says about `GZIP` that "This feature will be removed in a future release of gzip".

Is a «gzipWrapper» that is just `${gzip}/bin/gzip -n "$@"` a good replacement for
gzip as a build dependency then?
