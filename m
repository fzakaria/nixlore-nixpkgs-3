From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: copy systemd-binfmt.service in
Date: Tue, 22 Dec 2015 13:20:56 +0000
Message-ID: <11860.c166614958@nixpkgs.nixlore.dev>
In-Reply-To: <11860@nixpkgs.nixlore.dev>
References: <11860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11860#issuecomment-166614958
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this unit doesn't properly depend on `proc-sys-fs-binfmt_misc.mount`, which causes it to break. What's the best way to patch it up?
