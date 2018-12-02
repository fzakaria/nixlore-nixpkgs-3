From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mumble doesn't display anything
Date: Sun, 02 Dec 2018 00:13:04 +0000
Message-ID: <51196.c443469631@nixpkgs.nixlore.dev>
In-Reply-To: <51196@nixpkgs.nixlore.dev>
References: <51196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51196#issuecomment-443469631
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same error.

![screenshot from 2018-12-01 09-24-11](https://user-images.githubusercontent.com/91113/49334171-3faae580-f5cf-11e8-8ab8-e7db0304a11a.png)

So i used the package from unstable channel that has 2 newer commits. I will backport them to fix it.

https://github.com/NixOS/nixpkgs/commits/994826f6512c43ae3f4691b64c283a61259d91d1/pkgs/applications/networking/mumble/default.nix
