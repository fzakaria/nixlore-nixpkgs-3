From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim (and maybe vim): `v:progpath` is set to the unwrapped executable
Date: Sat, 15 Feb 2020 22:34:55 +0000
Message-ID: <78033.c586647617@nixpkgs.nixlore.dev>
In-Reply-To: <78033@nixpkgs.nixlore.dev>
References: <78033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78033#issuecomment-586647617
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know. I didn't find the upstream issue, so I don't know if there is a workaround or not. But the problem comes from the fact that the _unwrapped_ program is seen in process listings, whereas to be able to restore programs one would need to restart the _wrapper_ program. Not sure how to fix that...

EDIT: Found upstream issue: https://github.com/tmux-plugins/tmux-resurrect/issues/247
