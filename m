From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass show -c doesn't copy to clipboard
Date: Sat, 08 Apr 2017 17:26:00 +0000
Message-ID: <17296.c292732880@nixpkgs.nixlore.dev>
In-Reply-To: <17296@nixpkgs.nixlore.dev>
References: <17296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17296#issuecomment-292732880
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the patch from 493ab7b was removed from pass in edcbb6d. I am not sure why this was removed as this still doesn't seem to work for me. Additionally this patch was never applied to the version of clip() used in darwin as that clip() function resides in lib/password-store/platform.sh.

Would it be possible to get this patch added again and also make sure it works for darwin?
