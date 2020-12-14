From: "knuton" <knuton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wi-Fi fails to work when connman is enabled with networking.connman.enable = true.
Date: Mon, 14 Dec 2020 12:54:57 +0000
Message-ID: <23196.c744420093@nixpkgs.nixlore.dev>
In-Reply-To: <23196@nixpkgs.nixlore.dev>
References: <23196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23196#issuecomment-744420093
X-GitHub-Login: knuton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that this is related to https://github.com/NixOS/nixpkgs/issues/101963?

Applying @rnhmjoj's fix (https://github.com/NixOS/nixpkgs/pull/104722) I observe reliable availability of wifi in NixOS 20.09 (including on first boot), even when removing the dummy network workaround.
