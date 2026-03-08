From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Sun, 08 Mar 2026 13:37:14 +0000
Message-ID: <494341.c4019070958@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-4019070958
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260308133714.Jmwr_u_-ves0tn8iHHxsUi1C4VFsOpnMsfTq-Yhq7Zk@z>

Some specific subtitles seem to not display when on wayland, therefore I removed `NIXOS_OZONE_WL` support.

Weird thing is, I can't replicate it when running the appimage version with wayland and the same flags. I don't know what could be causing this issue so its simply removed for now.
