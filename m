From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening a shell with a python library should display a big warning
Date: Wed, 31 Oct 2018 13:40:49 +0000
Message-ID: <49396.c434690873@nixpkgs.nixlore.dev>
In-Reply-To: <49396@nixpkgs.nixlore.dev>
References: <49396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49396#issuecomment-434690873
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like the same problems C libraries have (once limited to a single python version), and C libraries work relatively well in a `nix-shell`… much better than the current state of Python libraries at least.

Anyway, as you appear to be firmly opposed to the idea, can we please reopen this on the theme of “opening a `nix-shell` with python libraries should display a big warning”? It would at least avoid the recurrent problems, and people not even noticing they are entering a shell with python libraries (like me, and I was very “wtf‽” when I had this stack trace mixing python2 and python3 code without having added anything python-related to my environment or shell -- or so I thought)…
