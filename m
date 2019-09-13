From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove newline in PS1
Date: Fri, 13 Sep 2019 15:11:34 +0000
Message-ID: <68599.c531276841@nixpkgs.nixlore.dev>
In-Reply-To: <68599@nixpkgs.nixlore.dev>
References: <68599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68599#issuecomment-531276841
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there _is_ a reason to have it, which is that commands that don't terminate their output with a newline don't mess up the prompt.

While messing up all other commands.

The thing is that this is non standard. NixOS (from what I know) is the only distro that does this. Also I'm pretty sure that in Ubuntu, commands that finish without newlines aren't messed up, how do they do it?

EDIT: Ubuntu doesn't fix it (and no one has ever complained about it)
