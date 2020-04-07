From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3 support for Hy
Date: Tue, 07 Apr 2020 19:49:53 +0000
Message-ID: <84510.c610586526@nixpkgs.nixlore.dev>
In-Reply-To: <84510@nixpkgs.nixlore.dev>
References: <84510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84510#issuecomment-610586526
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this working, but I had to set `doCheck = false` I figured out that I should set `checkPhase` to use pytest, but then It's like the `tests` directory isn't there I'll submit a PR with what I have:

https://github.com/NixOS/nixpkgs/pull/84661
