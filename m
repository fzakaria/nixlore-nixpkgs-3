From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Mon, 13 Apr 2020 15:32:22 +0000
Message-ID: <82461.c612950114@nixpkgs.nixlore.dev>
In-Reply-To: <82461@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#issuecomment-612950114
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I forgot about doing it that evening. Done it now though, only one `githubId` had to be fixed since then. One other change I made is that I removed the `description`s from the options, because they're useless and would be duplicated (once in `lib/tests/maintainers.nix` and once in `maintainers/maintainer-list.nix`).

I'll merge once @GrahamcOfBorg is happy
