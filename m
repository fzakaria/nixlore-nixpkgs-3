From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: collectd: enable a bunch of plugins (by adding more deps)
Date: Mon, 07 Jul 2014 17:45:25 +0000
Message-ID: <2951.c48211993@nixpkgs.nixlore.dev>
In-Reply-To: <2951@nixpkgs.nixlore.dev>
References: <2951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2951#issuecomment-48211993
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: 129 MiB is the size of the whole closure. The collectd store path itself is only 2 MiB. With these extra plugins, collectd grows to only 2.6 MiB, but pulls in lots of new dependencies... (I guess many of them are already installed on a typical system, so the increased size is probably not that noticeable).

I guess I'll commit this then.
