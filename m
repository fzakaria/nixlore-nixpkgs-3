From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.5.2 -> 2.5.3
Date: Fri, 23 Aug 2019 13:45:15 +0000
Message-ID: <67306.c524321094@nixpkgs.nixlore.dev>
In-Reply-To: <67306@nixpkgs.nixlore.dev>
References: <67306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67306#issuecomment-524321094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the absence of ability to use `--define-variable`, the current patch will have to suffice.

I doubt it is upstreamable though. Opened an issue against CMake: https://gitlab.kitware.com/cmake/cmake/issues/19632
