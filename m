From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Thu, 14 Mar 2019 11:47:09 +0000
Message-ID: <57622.c472818763@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-472818763
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With realgud, it might actually be an upstream issue see: https://github.com/realgud/realgud/issues/146 . With the other ones it seems to be harmless. I think what we are doing now is "correct" behaviour, since arch and debian do the same thing it seems.
