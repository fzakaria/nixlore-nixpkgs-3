From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Tue, 30 Apr 2019 14:59:36 +0000
Message-ID: <59189.c487986860@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-487986860
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR isn't ready, yet, and as far as I'm concerned, it won't be before we can generate elpa and org packages as well. 

Is this really true? In my experience the hard part about emacs packages is generating melpa. Org and elpa packages always worked perfectly with `emacs2nix`.
I would rather see this PR move ahead as-is and iterate on it later.
