From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very strange behavior of fetchpatch
Date: Fri, 19 Jan 2018 14:33:55 +0000
Message-ID: <34046.c358982065@nixpkgs.nixlore.dev>
In-Reply-To: <34046@nixpkgs.nixlore.dev>
References: <34046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34046#issuecomment-358982065
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the output of this stuff isn't supposed to have that `diff --git a/... b/...` in it, so the bug is "on the Mac side", and the hash we have today for that patch is incorrect. I still have no idea how that's happening.
