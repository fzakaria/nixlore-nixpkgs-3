From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `libreoffice` with `gdb` in `buildInputs` could be useful
Date: Sun, 24 Jun 2018 06:50:17 +0000
Message-ID: <18431.c399734011@nixpkgs.nixlore.dev>
In-Reply-To: <18431@nixpkgs.nixlore.dev>
References: <18431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18431#issuecomment-399734011
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I think I have since silently included this change into one of the bumps. Will move `gdb` from `buildInputs` to `nativeBuildInputs` as a part of cleanup of the current mess…
