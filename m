From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: fix missing app name and icon on Wayland
Date: Mon, 01 Jun 2020 23:26:58 +0000
Message-ID: <73528.c637178501@nixpkgs.nixlore.dev>
In-Reply-To: <73528@nixpkgs.nixlore.dev>
References: <73528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73528#issuecomment-637178501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `preFixup` looks suspicious. Is it still problem when manual `--argv0` override is removed? IIRC GTK 3 sets the desktop id from the program name and `makeWrapper` sets unwrapped `argv0` by default.
