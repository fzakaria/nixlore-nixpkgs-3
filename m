From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Mon, 23 Feb 2015 20:52:56 +0000
Message-ID: <6539.c75629289@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-75629289
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could quickly become a bikeshed fest, but ...

I think dashes are nice because we use this mechanism as a replacement for a version number, something to use when there actually is no version number to begin with. Some projects actually do use YYYY.MM date-like version numbers. Maybe it will be less confusing if we make the date aspect of the number really explicit?

Dashed date format is an ISO standard: http://en.wikipedia.org/wiki/ISO_8601. Well, to be fair, no-dash is also in that standard, but not the 'dot' style.
