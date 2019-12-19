From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: build with current gcc version
Date: Thu, 19 Dec 2019 19:05:10 +0000
Message-ID: <76050.c567620716@nixpkgs.nixlore.dev>
In-Reply-To: <76050@nixpkgs.nixlore.dev>
References: <76050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76050#issuecomment-567620716
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you attempt a build for this locally? I ran into issues using the default stdenv. Note that the CI here won't build arrayfire because cudatoolkit is closed source.
