From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't overspecify the julia version
Date: Mon, 19 Jan 2015 06:45:21 +0000
Message-ID: <5842.c70452181@nixpkgs.nixlore.dev>
In-Reply-To: <5842@nixpkgs.nixlore.dev>
References: <5842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5842#issuecomment-70452181
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Julia uses semantic versioning (http://semver.org), so the third
> digit (the patch level) represents backwards-compatible bug fixes
> only.

I am not sure if their build system doesn't change between patchlevel
releases. Did you check?

I guess when Julia is 1.0+, I will believe the claim that patchlevel
releases are safe without any further thought, now I am just not sure
(but cannot exclude they are safe).
