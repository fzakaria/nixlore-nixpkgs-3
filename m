From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Fri, 01 Apr 2016 11:45:48 +0000
Message-ID: <14349.c204361323@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-204361323
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I want to use [Rust support](https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-204140243) and that would just mean it won't find `racerd`. Still no good, for me.

It's not reasonable to do something like make the wrapper `__main__.py` actually a Python script instead of Bash?
