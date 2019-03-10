From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add subdirectories of site-lisp/ to Emacs' load-path
Date: Sun, 10 Mar 2019 21:07:06 +0000
Message-ID: <33412.c471344649@nixpkgs.nixlore.dev>
In-Reply-To: <33412@nixpkgs.nixlore.dev>
References: <33412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33412#issuecomment-471344649
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reverted this locally (or at least I think so, could be that the change was not propagated somehow), but still seems like paths are added, I see a lot of projects test directories being added to the `load-path` e.t.c.
