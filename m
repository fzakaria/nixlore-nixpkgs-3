From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs GUI doesn't respect XDG_DATA_DIRS
Date: Tue, 21 Apr 2020 11:58:45 +0000
Message-ID: <85672.c617135490@nixpkgs.nixlore.dev>
In-Reply-To: <85672@nixpkgs.nixlore.dev>
References: <85672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85672#issuecomment-617135490
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, of course, should've tried with vanilla Emacs (remove `.emacs.d` temporarily). Then, it works. So, maybe it's an issue in Spacemacs then.. Perhaps I'll close this, but any ideas are welcome anyway.
