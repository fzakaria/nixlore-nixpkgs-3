From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 17:43:58 +0000
Message-ID: <87895.c629392235@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629392235
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir are you sure about that? i'm finding neither `MOZ_ENABLE_WAYLAND` or `MOZ_DBUS_REMOTE` in `pkgs/application/networking/browsers/firefox`
neither do i see it in the generated `firefox.desktop` file or the wrapper that is `$out/bin/firefox`
