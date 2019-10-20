From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sun, 20 Oct 2019 14:46:48 +0000
Message-ID: <71389.c544259024@nixpkgs.nixlore.dev>
In-Reply-To: <71389@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#issuecomment-544259024
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test phases for all 3 packages go downloading random dependencies from pypi, certainly on macos 10.13. These dependencies instead need to be provided through nix via `checkInputs`.
