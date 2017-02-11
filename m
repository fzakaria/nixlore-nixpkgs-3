From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 55.0.2883.87 -> 56.0.2924.87 [nixos-stable]
Date: Sat, 11 Feb 2017 23:36:50 +0000
Message-ID: <22484.c279184115@nixpkgs.nixlore.dev>
In-Reply-To: <22484@nixpkgs.nixlore.dev>
References: <22484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22484#issuecomment-279184115
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the master log for intermittent commits, that I might have missed. There don't seem to be for chromium. Has something changed in the test suite, that we need to pull in?

The latest hydra build seems to have been deleted from the binary cache. I suppose that's because the it was manually restarted? http://hydra.nixos.org/build/47936180

> Are there security updates in this patch that are serious enough that we shouldn't revert it?

Definitely! https://chromereleases.googleblog.com/2017/01/stable-channel-update-for-desktop.html
