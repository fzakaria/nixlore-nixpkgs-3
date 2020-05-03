From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop launchers not accessible via GNOME until new login
Date: Sun, 03 May 2020 14:36:09 +0000
Message-ID: <86647.c623119780@nixpkgs.nixlore.dev>
In-Reply-To: <86647@nixpkgs.nixlore.dev>
References: <86647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86647#issuecomment-623119780
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of this long standing issue: https://github.com/NixOS/nixpkgs/issues/12757

IIRC, the gist is that when we have `/run/current-system/sw/share` in `XDG_DATA_DIRS` and do a configuration switch, the `sw` changes what it links to, but GNOME Shell keeps monitoring the place where `/run/current-system/sw/share/applications` pointed to before.
