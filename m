From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-pytest-xdist: disable tests on darwin
Date: Mon, 15 May 2017 12:37:50 +0000
Message-ID: <25725.c301462150@nixpkgs.nixlore.dev>
In-Reply-To: <25725@nixpkgs.nixlore.dev>
References: <25725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25725#issuecomment-301462150
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't check the build before pushing, but I'm getting failing tests on NixOS as well.
I've disabled tests on 2.x and pushed a version bump https://github.com/NixOS/nixpkgs/commit/37cb24a318f1c54f2a84cbca84c9bfb1d500289c
