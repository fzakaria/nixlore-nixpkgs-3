From: "fkorotkov" <fkorotkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktemp from coreutils doesn't work on darwin
Date: Mon, 09 Apr 2018 13:35:46 +0000
Message-ID: <38578.c379754006@nixpkgs.nixlore.dev>
In-Reply-To: <38578@nixpkgs.nixlore.dev>
References: <38578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38578#issuecomment-379754006
X-GitHub-Login: fkorotkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer do you think it's reasonable to prioritize user defined packages in `$PATH`? In this case I can create a separate issue.

I'm closing this issue since `mktemp` from `darwin.shell_cmds` works.
