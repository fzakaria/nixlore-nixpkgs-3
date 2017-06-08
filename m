From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-*-bin: updates
Date: Thu, 08 Jun 2017 11:43:24 +0000
Message-ID: <26462.c307079214@nixpkgs.nixlore.dev>
In-Reply-To: <26462@nixpkgs.nixlore.dev>
References: <26462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26462#issuecomment-307079214
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm… Does `firefox-bin` set `gtk3` attribute on the unwrapped version? I think `wrapFirefox` sets `XDG_DATA_DIRS` needed by `gtk3` only when `browser.gtk3` attribute exists.
