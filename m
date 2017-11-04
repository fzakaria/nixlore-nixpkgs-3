From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Sat, 04 Nov 2017 21:39:05 +0000
Message-ID: <30517.c341931574@nixpkgs.nixlore.dev>
In-Reply-To: <30517@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#issuecomment-341931574
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is that possible to have both default to none, when there is one window manager enabled? I thought this code used to pick the only active element as the default.

I guess we should back it out, and figure out the issue with the default computation.
