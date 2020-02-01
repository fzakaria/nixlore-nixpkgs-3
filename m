From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't open links in Firefox
Date: Sat, 01 Feb 2020 07:37:20 +0000
Message-ID: <78961.c581004385@nixpkgs.nixlore.dev>
In-Reply-To: <78961@nixpkgs.nixlore.dev>
References: <78961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78961#issuecomment-581004385
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about Discord's packaging but perhaps it would be possible to use `autoPatchelfHook` instead of setting `LD_LIBRARY_PATH`?
