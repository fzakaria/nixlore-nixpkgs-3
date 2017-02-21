From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: remove
Date: Tue, 21 Feb 2017 15:30:36 +0000
Message-ID: <23047.c281377514@nixpkgs.nixlore.dev>
In-Reply-To: <23047@nixpkgs.nixlore.dev>
References: <23047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23047#issuecomment-281377514
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlorentBecker just FYI, we often package pre-releases and so on. Half of my Nix expressions use fetchFromGitHub with a raw hash revision rather than a tag 😄 either because I want something before the maintainers make a release or because lots of maintainers don't bother doing full releases. It also makes updating an expression trivial when the release finally comes out, since it's usually just a version bump.
