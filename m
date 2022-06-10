From: "airways" <airways@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xonsh modules
Date: Fri, 10 Jun 2022 11:05:47 +0000
Message-ID: <75786.c1152245054@nixpkgs.nixlore.dev>
In-Reply-To: <75786@nixpkgs.nixlore.dev>
References: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786#issuecomment-1152245054
X-GitHub-Login: airways
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still happening to me.

@Lassulus where does this config go for your workaround? I tried to put it into ~/.xonshrc and that resulted in syntax errors so that might not be the right place?

*Edit:* My issue seems to have been completely different, I somehow didn't have pip installed? hrm

`sudo apt install python3-pip` was all I needed to do.
