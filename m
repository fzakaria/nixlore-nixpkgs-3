From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update python-dateutil 2.6.1 -> 2.7.3
Date: Sun, 03 Jun 2018 22:47:21 +0000
Message-ID: <41413.c394197867@nixpkgs.nixlore.dev>
In-Reply-To: <41413@nixpkgs.nixlore.dev>
References: <41413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41413#issuecomment-394197867
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR has been rebased.

Version 2.7.x ([changelog](https://github.com/dateutil/dateutil/blob/2.7.3/NEWS#L97)) most notably drops support for Python 2.6 and 3.2, whereas versions 2.7 and 3.6 are used in NixOS. Other changes mostly consist of bug fixes, feature addition and a few deprecation. I hope this doesn't break other packages.

As a side note, updating this library would enable the resolution of some issues in other packages like [this one](https://github.com/Kozea/Radicale/issues/646).
