From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox in 'master' crashes every time I try to download a file
Date: Thu, 04 May 2017 18:43:00 +0000
Message-ID: <25505.c299273959@nixpkgs.nixlore.dev>
In-Reply-To: <25505@nixpkgs.nixlore.dev>
References: <25505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25505#issuecomment-299273959
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are `gsettings_desktop_schemas` and `gtk3`; there are `/share` and `/share/gsettings-schemas/gsettings-desktop-schemas-*`. Adding some combination of these to `XDG_DATA_DIRS` could help. I guess the wrapper needs updating…
