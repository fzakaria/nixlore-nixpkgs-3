From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] [WIP] X11 updates and refactor
Date: Tue, 16 Oct 2018 18:45:57 +0000
Message-ID: <48549.c430353184@nixpkgs.nixlore.dev>
In-Reply-To: <48549@nixpkgs.nixlore.dev>
References: <48549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48549#issuecomment-430353184
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these should be all package updates from january 2016 until now which got announced over `xorg-announce`, except for:
- packages already covered by @dtzWill
    - ~`libdrm` https://github.com/NixOS/nixpkgs/pull/48217~ - superseded by 2.4.96
    - `libSM` https://github.com/NixOS/nixpkgs/pull/48174
    - `libx11` https://github.com/NixOS/nixpkgs/pull/48115
- the `*proto` packages, which need to be built implicitly from common upstream package `xorg-proto`
    - `*proto` (removal)
    - `xorg-proto` (init at 2018.4)
    - `xorg-server` (1.19.6 -> 1.20.2)
