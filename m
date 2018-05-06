From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.4.1 -> 3.8.0
Date: Sun, 06 May 2018 20:34:50 +0000
Message-ID: <40041.c386911114@nixpkgs.nixlore.dev>
In-Reply-To: <40041@nixpkgs.nixlore.dev>
References: <40041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40041#issuecomment-386911114
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it was :)

The arm atlas failure is known and the darwin one is just a timeout. I'm still locally running a `nox-review` to make sure the reason liblapack was pinned at an old version is gone. Since some of its reverse dependencies have a slow build, thats taking a while.

I'll ping you when thats done.
