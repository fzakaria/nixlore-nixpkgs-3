From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc and taskwarrior use deprecated 'have' command from bash-completion package
Date: Fri, 01 Jan 2016 13:19:43 +0000
Message-ID: <9616.c168306132@nixpkgs.nixlore.dev>
In-Reply-To: <9616@nixpkgs.nixlore.dev>
References: <9616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9616#issuecomment-168306132
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, that error message indicates a broken bash completion file. The `have` command is deprecated. Instead, `_have` should be used. Do you source any completion files explicitly in your ~/.bashrc file?
