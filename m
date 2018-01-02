From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Tue, 02 Jan 2018 17:22:22 +0000
Message-ID: <33218.c354820850@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-354820850
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem was that, the startup script start.sh contained the following lines [...]

Oh, I see. This will be fixed when https://github.com/NixOS/nixpkgs/pull/31263 gets in: there are quite a few games that override `LD_LIBRARY_PATH`. For now, it requires manual patching :-(
