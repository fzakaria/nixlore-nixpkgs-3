From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 07 Nov 2018 19:42:48 +0000
Message-ID: <48637.c436752385@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-436752385
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>That output is really confusing when it can't find the default plank themes.
I would think it would be able to find plank in XDG_DATA_DIRS.
>Can you see if you can reproduce this issue after moving ~/.config ~/.local ~/.cache out so they can be recreated?

After i deleted or moved the directories, it has the Gtk+ theme and different items. Errors didn't appear again. So problem is not reproducible on a fresh install. :+1:
