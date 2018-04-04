From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots and rootston
Date: Wed, 04 Apr 2018 01:29:59 +0000
Message-ID: <38344.c378450697@nixpkgs.nixlore.dev>
In-Reply-To: <38344@nixpkgs.nixlore.dev>
References: <38344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38344#issuecomment-378450697
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rootston will never be intended for downstream packages, it's an internal thing we use for testing.

We basically intended to use it for that (testing) as well. I don't see why someone would use it like a real compositor (except it would gain a lot of features, but AFAIK that definitely isn't supposed to happen).

> Ugh, no we shouldn't. Distros shouldn't package software without tagged upstream releases imo.

Ugh, well, then you shouldn't complain if they do (e.g. there are two AUR packages as well) :P (SCNR)
And unfortunately there are even some "stable" software projects out there without tagged upstream releases.
