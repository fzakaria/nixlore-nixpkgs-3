From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove .dir-locals.el
Date: Wed, 10 Oct 2018 15:14:07 +0000
Message-ID: <48157.c428612233@nixpkgs.nixlore.dev>
In-Reply-To: <48157@nixpkgs.nixlore.dev>
References: <48157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48157#issuecomment-428612233
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR I was also annoyed by this new file because every time it asked me about these variables was not the time for me to review this file.
In the Coq project, we have decided to get rid of such `.dir-local.el` and instead provide a `coqdev.el` file that people can choose to load.
In Nix, there is indeed the EditorConfig file already for which I have installed the Emacs package (although I'm not quite sure what it does).
