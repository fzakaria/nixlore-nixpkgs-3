From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qtwebview to 5.11 and 5.12 packages
Date: Fri, 01 Mar 2019 18:09:46 +0000
Message-ID: <56577.c468757215@nixpkgs.nixlore.dev>
In-Reply-To: <56577@nixpkgs.nixlore.dev>
References: <56577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56577#issuecomment-468757215
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how this can work on linux. Shouldn't it require qtwebengine there?

It does work, but that's a good question. When I was researching this, I've seen that qtwebengine is listed in the `recommends` section in this [Conan recipe](https://github.com/bincrafters/conan-qt/blob/stable/5.12.1/qtmodules.conf#L228), so I figured I could leave it out. But I can add it to the PR.
