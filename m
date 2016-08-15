From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: bump default to 4.6
Date: Mon, 15 Aug 2016 08:20:50 +0000
Message-ID: <17744.c239751369@nixpkgs.nixlore.dev>
In-Reply-To: <17744@nixpkgs.nixlore.dev>
References: <17744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17744#issuecomment-239751369
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As much as I'd like to have a kernel bump in 16.09, I can't think of feasible way of doing it.

We pick a kernel for a release that will be maintained upstream for the whole duration of our NixOS release (and a few months further, for those waiting on upgrading).

[Stable](https://www.kernel.org/category/releases.html) kernel releases are maintained 2-3 months, failing to reach our support term.

[Greg](https://plus.google.com/+gregkroahhartman/posts/DjCWwSo7kqY) announced next LTS kernel will be 4.9, estimated to be released in November 2016.

I've also asked Greg on that thread why LTS is so late and he replied LTS is released once a year. Based on current history that's [not really true](https://www.kernel.org/category/releases.html), but this are the constraints we have to live with.
