From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Sun, 24 May 2026 16:28:52 +0000
Message-ID: <15516.c4529341488@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-4529341488
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but the link you posted looks like it places the binaries in `/bin/` are you sure this helps to solve this issue? The error message says it is looking for it in `/usr/sbin`. Is the error message just inaccurate and it actually looks for them in multiple places or do we need to patch something else for it to use the correct paths?

(I can't remount the filesystem to test right now, but I'll just try as soon as I can)
