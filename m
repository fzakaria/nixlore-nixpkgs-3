From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Sun, 05 Feb 2017 21:44:24 +0000
Message-ID: <14349.c277552130@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-277552130
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I have completely missed this discussion. I have written the Nix expression for ycmd, and I only use it with vim/emacs, which do call it as a normal process. That's why wrapping python scripts in bash ones worked fine.

Making a wrapper script written in python seems the best solution for me. It should allow both running it as a python script and as a normal process, too.
