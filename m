From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libinput: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 11:29:59 +0000
Message-ID: <602730.c7769060480@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730#issuecomment-7769060480
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're disabling `-Werror` for sway-unwrapped then we can revert https://github.com/NixOS/nixpkgs/commit/3584e7fe41e00d8de92772dde2fd18ea69eb3696 (from https://github.com/NixOS/nixpkgs/pull/601729) which adds a patch to handle a new enum value introduced in libinput 1.32
