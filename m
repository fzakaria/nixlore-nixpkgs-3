From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: 0.8 -> 0.10
Date: Thu, 27 Sep 2018 14:44:44 +0000
Message-ID: <47403.c425120254@nixpkgs.nixlore.dev>
In-Reply-To: <47403@nixpkgs.nixlore.dev>
References: <47403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47403#issuecomment-425120254
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this explicitly need `python2`, or would `python` do?

I’ve wasted many hours on scripts that didn’t specify their python version correctly, so I’m never going to underspecify that again. In this case, old-style `%` interpolation is used.
