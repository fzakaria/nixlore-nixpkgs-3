From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Sun, 05 Jul 2020 22:19:19 +0000
Message-ID: <67465.c653946031@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-653946031
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank, sorry, i do not know how i was looking. In fact, my `~/.mnt` directory had "wrong" permissions. I had `~/.mnt` and `~/.mnt2`, and `~/.mnt2`'s permissions were "right", but `~/.mnt`'s permissions were "wrong". When using `drwxr-xr-x` permissions, installation goes through fine. Sorry for the fuss.

So, maybe, when i thought that re-partitionning the flash drive fixed the issue, it just happened that i mounted it under `~/.mnt2` instead of under `~/.mnt`.
