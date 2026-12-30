From: "joeiko3424-svg" <joeiko3424-svg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Wed, 30 Dec 2026 22:44:35 +0000
Message-ID: <472828.c8236999689@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-8236999689
X-GitHub-Login: joeiko3424-svg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on @Sisuthros's point about the September 2026 vs. December 2027 split:

Now that Article 14 reporting is actively in force, the immediate operational gap for teams shipping commercial products on `nixpkgs` isn't missing CPE strings—it's maintaining a verifiable, timestamped evidence trail that links a specific release's SBOM digest (CycloneDX/SPDX) to the 24h early-warning, 72h notification, and 14d final-report SLA clocks when an actively exploited vulnerability hits. Having raw derivation/SBOM JSON on disk without a tamper-evident triage timeline is where teams get tripped up during market surveillance inquiries.

*(Disclosure: I'm the founder of Oikonomia Architektur — we build a hash-only EU CRA Article 14 24h/72h/14d timeline & SBOM evidence vault for engineering teams at https://www.oikonomia-platform.com/eu-cra-vault.)*
