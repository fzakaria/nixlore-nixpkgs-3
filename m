From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Tue, 19 May 2020 00:12:46 +0000
Message-ID: <88101.c630500094@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-630500094
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, that seems pretty weird as gnome doesn't launch through that code path (it just uses the upstream session files).

I thought it was weird too.. Actually this error on Hydra is exactly what I was seeing too.
It turns out it's just test flakiness and the tests are passing just fine after a few attempts.
