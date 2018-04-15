From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Sun, 15 Apr 2018 13:24:43 +0000
Message-ID: <38788.c381406404@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#issuecomment-381406404
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to see these in Nixpkgs (chromium is, gitlab also but is causing trouble), but they require dedicated maintainers, and typically more than one as well.
> If there is a working implementation, stable over some time, then it can absolutely go in. Until then I suggest to keep it in an overlay and find collaborators for it.

Since I resurrected the sage build (current nixpkgs sage rebuilds all its dependencies in isolation), some people already helped me debug it. Among them (non-comprehensive) @7c6f434c, @dtzWill, @vcunat.

Other people reported issues for it:
- https://github.com/NixOS/nixpkgs/issues/36235
- https://github.com/NixOS/nixpkgs/issues/31714
- https://github.com/NixOS/nixpkgs/pull/34724
- https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-377469632

While that doesnt proof that theres sufficient interest to sustain it, I think its worth to give it a shot. I don't think maintaining an overlay would work as well.
