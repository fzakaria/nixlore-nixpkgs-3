From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba: reduce bloat by linking dynamically
Date: Sat, 14 Mar 2015 13:16:59 +0000
Message-ID: <110.c80457008@nixpkgs.nixlore.dev>
In-Reply-To: <110@nixpkgs.nixlore.dev>
References: <110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110#issuecomment-80457008
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington: any ideas about this issue? I see the size of `samba` is ~72MB currently, and we also have `samba_light` with ~113MB size (and less dependencies). I suspect that not supplying some dependencies forces samba to pack more stuff in, so it isn't really clear which is lighter (perhaps depending on other installed packages).
