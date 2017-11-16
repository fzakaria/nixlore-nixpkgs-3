From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mu: correctly install mu4e by moving it to emacs' load-path.
Date: Thu, 16 Nov 2017 09:15:33 +0000
Message-ID: <31722.c344861751@nixpkgs.nixlore.dev>
In-Reply-To: <31722@nixpkgs.nixlore.dev>
References: <31722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31722#issuecomment-344861751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I agree. Additionally, moving all emacs-lisp files into `share/emacs/site-lisp/` will cause name collisions sooner or later. Anyway: we solve the problem by its root, I'd suggest to merge this work-around.
