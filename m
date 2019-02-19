From: "tavianator" <tavianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.3.2 -> 1.3.3
Date: Tue, 19 Feb 2019 13:48:30 +0000
Message-ID: <55911.c465134148@nixpkgs.nixlore.dev>
In-Reply-To: <55911@nixpkgs.nixlore.dev>
References: <55911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55911#issuecomment-465134148
X-GitHub-Login: tavianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin failure looks like https://github.com/NixOS/nixpkgs/issues/19098

If you build without `release` it will pick up CFLAGS from the build environment.
