From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: 3.30.1.2 -> 3.30.2
Date: Thu, 17 Jan 2019 23:16:13 +0000
Message-ID: <54220.c455367840@nixpkgs.nixlore.dev>
In-Reply-To: <54220@nixpkgs.nixlore.dev>
References: <54220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54220#issuecomment-455367840
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog looks harmless:



Version 3.30.2
==============
- Translation updates
- Fixes for build tests

Media-keys:
- Default to interactive shutdown action for power button if
  the action is not supported.
- Increase GSD_REENABLE_POWER_BUTTON_DELAY to 3 seconds
- Add mapping for Ctrl + media-key for some media-keys

Rfkill:
- Fix GIOChannel encoding

Color:
- Correct temperature interpolation corner cases
