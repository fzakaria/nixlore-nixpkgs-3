From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Mon, 01 Oct 2018 20:23:16 +0000
Message-ID: <47542.c426049605@nixpkgs.nixlore.dev>
In-Reply-To: <47542@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#issuecomment-426049605
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek I was able to investigate the gcc-arm-embedded-7 compatibility further and found out that the only package that failed with the new gcc-arm-embedded-7 is `blackmagic`. Luckily, this issue was fixed in their git, so I updated it to the latest revision. Are you OK with that @pjones? This is applied in 4b4e256ed29b472dc7d189dd38c115cf3ad0e6d8, which now passed the `nox-review`.
