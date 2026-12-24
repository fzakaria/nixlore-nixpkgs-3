From: "mfairley" <mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fleet: 4.96.1 -> 5.0.1
Date: Thu, 24 Dec 2026 02:03:13 +0000
Message-ID: <605289.c8016966784@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289#issuecomment-8016966784
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224020313.3KPqJcEgW4uA-O9xFVKFGZjTzFTU81ABB4bhHFjzfi4@z>

Sounds good! I opened #606741 to bump `fleet` / `fleetctl` to `4.96.1` first (kept minimal for backporting to `release-26.11`), and added a release note entry in `doc/release-notes/rl-2705.section.md` here for the `5.x` breaking changes and `>= 4.95.0` upgrade prerequisite.

I'll rebase this PR onto `master` once #606741 is merged.
