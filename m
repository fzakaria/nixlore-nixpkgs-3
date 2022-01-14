From: "packetizeme" <packetizeme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Fri, 14 Jan 2022 22:19:29 +0000
Message-ID: <84803.c1013511569@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-1013511569
X-GitHub-Login: packetizeme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As noted by OP, setting `TMPDIR` to `/tmp` fixes the tests.

As a quick fix for those encountering this issue while trying to figure out why they can't update, running `unset TMPDIR` before build worked for me.
