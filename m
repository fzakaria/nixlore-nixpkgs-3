From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Fri, 12 Nov 2021 20:09:09 +0000
Message-ID: <82609.c967459610@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-967459610
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the PR with a bump to `0.7.2`, and the application now launches, but I am unsure of some of the functionality at the moment.

There is also the `Restart OpenRazer` functionality that we might want to patch.
Currently, it seems to require `psutil` (Python module) and `killall`
