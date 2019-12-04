From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Wed, 04 Dec 2019 08:01:05 +0000
Message-ID: <73194.r326656885@nixpkgs.nixlore.dev>
In-Reply-To: <73194@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194#pullrequestreview-326656885
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't propagate packages into a user environment. This should basically never be done as it is likely to cause collisions.
