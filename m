From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos manual: releases workflow improvements
Date: Sun, 02 Sep 2018 20:36:39 +0000
Message-ID: <45957.c417958041@nixpkgs.nixlore.dev>
In-Reply-To: <45957@nixpkgs.nixlore.dev>
References: <45957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45957#issuecomment-417958041
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would use `git checkout -b release-17.09` instead of `-B`. as following the advice in e.g. a sleep-deprived state of mind, could replace the branch locally! (Minor headache as it should be a protected branch.)

Let's keep this open for other gotchas and improvements.
