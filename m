From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Sun, 27 Oct 2019 15:30:13 +0000
Message-ID: <71578.c546705225@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-546705225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, i was thinking of going to the commit where it was bumped to 1.0, and freezing the previous the previous toolchain and aliasing it to bazel_0_x
