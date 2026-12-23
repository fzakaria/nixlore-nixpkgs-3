From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:31:05 +0000
Message-ID: <606534.c8000340071@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#issuecomment-8000340071
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223163105.Bly7YoELozFyoKvxoUJUO6Wx27FKBlBeoWGkK8JGY64@z>

> The PR's base branch is set to master, but this PR causes 1556 rebuilds.

removed python-slugify bump as it doesn't appear to be a hard requirement for music-assistant
