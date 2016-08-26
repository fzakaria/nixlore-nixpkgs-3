From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Fri, 26 Aug 2016 12:06:55 +0000
Message-ID: <17943.c242717802@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-242717802
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll try that.

The problem with `--enable-user-sessions` may have been a failure to set up the environment correctly. I'll investigate that, too. In the long run, we'll need socket activation through systemd as that will be the only way to get a session bus with kdbus. That's not an immediate concern, though.
