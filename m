From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sun, 16 Sep 2018 16:11:31 +0000
Message-ID: <46724.r155749987@nixpkgs.nixlore.dev>
In-Reply-To: <46724@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#pullrequestreview-155749987
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay, can you then leave a comment, maybe at the `buildPhase` or `src`, explaining that it only fetches a binary and that the source build is possible (linking to the PKGBUILD), but blocked on msbuild?
