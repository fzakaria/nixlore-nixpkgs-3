From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2 - make SDL2 pkg-config require x11, where appropriate
Date: Tue, 26 Jan 2016 07:16:55 +0000
Message-ID: <12586.c174867410@nixpkgs.nixlore.dev>
In-Reply-To: <12586@nixpkgs.nixlore.dev>
References: <12586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12586#issuecomment-174867410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream link: https://bugzilla.libsdl.org/show_bug.cgi?id=3246. I'd maybe wait for them, as over-linking is a reasonable concern. It's possible that adding `--as-needed` would "do the right thing".
