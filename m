From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit-tmpdir hook: use abspath matching on RPATH entries
Date: Sat, 01 Dec 2018 20:39:42 +0000
Message-ID: <51317.c443456765@nixpkgs.nixlore.dev>
In-Reply-To: <51317@nixpkgs.nixlore.dev>
References: <51317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51317#issuecomment-443456765
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although it'd be interesting to match start-of-string (which is the correct thing to do), I think actually the package that I had problems with get solved by https://github.com/nixos/nixpkgs/commit/551aecfa833d00bb061ff8bf64e7906b93813aa6 (added just two weeks ago).
