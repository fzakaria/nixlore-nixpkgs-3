From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Tue, 10 Feb 2026 10:54:28 +0000
Message-ID: <368449.c3876874668@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-3876874668
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260210105428.8yUd1bDVbchilosAJ9A45NLWHkRMbUdwvEq2tLed9YM@z>

Do NixOS tests support having non-tmpfs filesystems? If yes, I'd recommend creating a few NixOS tests with different configs (full btrfs, ext4 root + btrfs home etc.) to make sure this continues to work in the future, and also for a hermetic testing environment.
