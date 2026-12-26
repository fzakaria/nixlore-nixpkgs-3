From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devenv
Date: Sat, 26 Dec 2026 23:41:02 +0000
Message-ID: <606560.c8106587689@nixpkgs.nixlore.dev>
In-Reply-To: <606560@nixpkgs.nixlore.dev>
References: <606560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606560#issuecomment-8106587689
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed on master in #607650 by switching `devenv` from `nixVersions.nixComponents_git` to `nixVersions.nixComponents_2_35`, which closed #606791 instead of this issue. This should be good to close
