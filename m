From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Handbrake 0.9.9 and break out its patches
Date: Sat, 03 May 2014 19:00:34 +0000
Message-ID: <2482.c42113475@nixpkgs.nixlore.dev>
In-Reply-To: <2482@nixpkgs.nixlore.dev>
References: <2482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2482#issuecomment-42113475
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How dependent is handbrake of having patched dependencies? I didn't read through all the patches (thoroughly), but the idea of it is a bit scary, seen from a distro maintainer's perspective. I mean, I think distros should modify upstream projects as little as possible. And modifying several packages just because of what one project needs feels wrong.

It'd be nice to have a bit more info on what each patch does. For example, I don't know whether `libdvdnav/A05-forward-seek.patch` is a feature or a bugfix... I'm no libdvdnav expert :-)

If you were to split the PR into one commit per modified package (dependency) and add handbrake in the last commit, review would be easier.

All in all, it's a -1 from me (in the current state).
