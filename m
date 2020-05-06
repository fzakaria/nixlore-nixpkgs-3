From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Teams shows blank window
Date: Wed, 06 May 2020 09:43:47 +0000
Message-ID: <87069.c624546846@nixpkgs.nixlore.dev>
In-Reply-To: <87069@nixpkgs.nixlore.dev>
References: <87069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87069#issuecomment-624546846
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odd. I also used home-manager, and the .desktop is in .nix-profile/share/applications, but when it's running there's an empty space instead of the icon on the dash.

do you have output for `env | grep profile/share/app`? I don't, but the share/ directory does show up in `XDG_DATA_DIRS`.
