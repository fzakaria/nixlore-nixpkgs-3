From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add subdirectories of site-lisp/ to Emacs' load-path
Date: Sun, 07 Jan 2018 14:16:38 +0000
Message-ID: <33412.c355825685@nixpkgs.nixlore.dev>
In-Reply-To: <33412@nixpkgs.nixlore.dev>
References: <33412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33412#issuecomment-355825685
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij This actually seems to be the default behavior for Emacs - at least for packages it ships with. See `$out/share/emacs/25.3/lisp/calc` for an example or run `emacs -Q -batch --eval "(pp load-path)"` to check the default value of `load-path` (it includes subdirectories)
