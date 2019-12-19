From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: 3.6.0-beta5 -> 3.6.0-rc1
Date: Thu, 19 Dec 2019 12:36:28 +0000
Message-ID: <75924.c567472586@nixpkgs.nixlore.dev>
In-Reply-To: <75924@nixpkgs.nixlore.dev>
References: <75924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75924#issuecomment-567472586
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird that nothing built on nix-review

That's because the update is already in master (I've pushed it directly yesterday): https://github.com/NixOS/nixpkgs/commit/4cccc3c543bd9b9cf289f44b610e866a743e5124
Unfortunately the GitHub UI shows the diff anyway in these cases.

@alapshin please let me know if you're interested in actively maintaining Android Studio (i.e. subscribing to the RSS-Feed and updating/testing the package). I don't use it anymore and it would be useful to have a maintainer that actively uses Android Studio and can e.g. also test the emulator.
