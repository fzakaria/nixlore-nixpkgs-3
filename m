From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks-org: init at 15.15
Date: Fri, 08 May 2026 23:57:04 +0000
Message-ID: <518221.r4256051314@nixpkgs.nixlore.dev>
In-Reply-To: <518221@nixpkgs.nixlore.dev>
References: <518221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518221#pullrequestreview-4256051314
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260508235704.-MQYZHtpD47ANJE5RE89cVfZR5WupX4ByXYv6GeG0hM@z>

## Pull request overview

Adds a new Nixpkgs package for the Tasks.org Linux desktop release (Compose Desktop/JVM), enabling installation and launching via Nix/NixOS.

**Changes:**
- Introduces `pkgs/by-name/ta/tasks-org/package.nix` to fetch and install the upstream prebuilt `linux-amd64` tarball for version 15.4.1.
- Uses `autoPatchelfHook` plus a wrapper to help the bundled runtime find required shared libraries.
- Patches the upstream desktop entry to point at the Nix store-installed executable path.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
