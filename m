From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Mon, 12 Feb 2018 14:34:20 +0000
Message-ID: <34831.c364940021@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#issuecomment-364940021
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mind pointing me to an example of what this would look like (e.g. a package that does this)?

Here is one where a shared source is used by multiple derivations: https://github.com/NixOS/nixpkgs/pull/34611

> building everything in the main package

From my point of view - "it depends".  The go binaries are pretty big so the nice thing to do is to split it up and people can pull in just what they need.
