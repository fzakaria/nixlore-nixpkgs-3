From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 18:48:44 +0000
Message-ID: <84610.c610558644@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610558644
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I think multiple outputs were made exactly for these usecases. We should get `notmuch.lib` to work, instead of reinventing `notmuch-lib`.

I assume `bin/notmuch-emacs-mua` and `share/emacs` would both need to be moved to the `emacs` output - How did the mutli-output approach fail? In the case of circular references, it should show where.

Do you have the commits somewhere that tried to move emacs to a separate output? I could then take a look.
