From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quast: init at 5.0.2
Date: Sun, 06 Oct 2019 20:56:39 +0000
Message-ID: <70401.c538787316@nixpkgs.nixlore.dev>
In-Reply-To: <70401@nixpkgs.nixlore.dev>
References: <70401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70401#issuecomment-538787316
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on macos 10.13 & executable appears to work, but no tests so I've no confidence it _actually_ works.

Are you sure you wouldn't prefer to expose the executables as `quast` rather than `quast.py`?
