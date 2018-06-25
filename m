From: "phisigma" <phisigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Mon, 25 Jun 2018 10:44:36 +0000
Message-ID: <18012.c399909718@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-399909718
X-GitHub-Login: phisigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related with [bugs.debian.org/cgi-bin/bugreport.cgi?bug=841878](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=841878)?

I use Ubuntu 18.04 with Mate and running `/usr/lib/x86_64-linux-gnu/polkit-mate/polkit-mate-authentication-agent-1` solves the problem, but only temporary. Furthermore, when you create another admin user and log into his account, he does not observe any errors.

Perhaps there is a permanent solution for my account? (Besides adding above polkit command to startup programms.)
