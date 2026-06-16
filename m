From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.0
Date: Tue, 16 Jun 2026 22:20:36 +0000
Message-ID: <411219.rc3424374413@nixpkgs.nixlore.dev>
In-Reply-To: <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev> <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r3424374413
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616222036.ZDFRXoF6LnibnBidZjGH2mWuN6R5n6epAEhC490zoMU@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I would rather do this as an override or inheriting almost everything from mongoc inside by-name, we are moving away from all-packages.nix file
