From: "tulku" <tulku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Sun, 27 Dec 2026 15:33:11 +0000
Message-ID: <580618.c8123906104@nixpkgs.nixlore.dev>
In-Reply-To: <580618@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#issuecomment-8123906104
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227153311.4fsdNAdvt-Ws_LsIM3NYhPXWOFKmL8F0eo3aW_kLe5c@z>

Thanks! 2026.8 doesn't depend on OpenTelemetry, so it isn't blocked by the logfire update. It may still be worth merging this PR on 2026.8.x (2026.8.7 is the latest) with the no-FIPS patch.

authentik has to be upgraded one major release at a time (https://docs.goauthentik.io/install-config/upgrade/), so users on 2026.5 need a 2026.8 step in nixpkgs before 2026.11 anyway.
