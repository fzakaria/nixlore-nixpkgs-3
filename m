From: "ddevault" <ddevault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots and rootston
Date: Wed, 04 Apr 2018 01:20:58 +0000
Message-ID: <38344.c378449256@nixpkgs.nixlore.dev>
In-Reply-To: <38344@nixpkgs.nixlore.dev>
References: <38344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38344#issuecomment-378449256
X-GitHub-Login: ddevault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rootston will never be intended for downstream packages, it's an internal thing we use for testing.

>Edit: And btw if you don't want other people to package wlroots yet you could e.g. put a bold comment at the top of the readme, that the API is unstable, might be broken, and wlroots shouldn't be packaged yet. I don't know if that would really help but at least everyone visiting https://github.com/swaywm/wlroots would be aware of it ;)

Ugh, no we shouldn't. Distros shouldn't package software without tagged upstream releases imo.
