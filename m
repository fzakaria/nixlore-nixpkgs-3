From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Fri, 18 Sep 2020 23:16:52 +0000
Message-ID: <83149.r491828235@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#pullrequestreview-491828235
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`"--with-lqr=yes"` probably works just as `"--with-lqr"` without the `=yes`.

This seems like it might be useful to some people? Idk how the feature set of packages like this is decided on, tbh.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
