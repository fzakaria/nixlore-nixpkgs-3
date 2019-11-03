From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Sun, 03 Nov 2019 14:03:16 +0000
Message-ID: <67392.r310818645@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#pullrequestreview-310818645
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think packages should instead declare that variable in their `passthru`. E.g., for Python we have
`python3.interpreter` which is the path to the Python executable (`python3.executable`).

Don't we also somewhere have an attribute set which a bunch of these executables?
