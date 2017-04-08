From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kakoune connection breaks due changed TMPDIR inside nix-shell
Date: Sat, 08 Apr 2017 09:29:19 +0000
Message-ID: <24738.c292706495@nixpkgs.nixlore.dev>
In-Reply-To: <24738@nixpkgs.nixlore.dev>
References: <24738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24738#issuecomment-292706495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I don't know why they are different historically. Probably `/run/user/` is better shielded against interference of other user.
