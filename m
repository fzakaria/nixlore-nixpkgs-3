From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest_3: fix build
Date: Tue, 09 Jul 2019 14:47:36 +0000
Message-ID: <64445.r259554565@nixpkgs.nixlore.dev>
In-Reply-To: <64445@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445#pullrequestreview-259554565
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add the old build as a versioned attribute, i.e. `pluggy_0_8_1`. Then we can override the version for the python-2.x package set on the top-level so that all builds depending on `pluggy` get a consistent version.
