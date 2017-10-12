From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Thu, 12 Oct 2017 13:06:06 +0000
Message-ID: <30348.c336129029@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-336129029
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related?

* [systemd-logind must be restarted every ~1000 SSH logins to prevent a ~25 second delay](https://bugs.launchpad.net/ubuntu/+source/systemd/+bug/1591411)
* [dbus bug Bug 95263 - unix fd in-flight counting broken](https://bugs.freedesktop.org/show_bug.cgi?id=95263) with a fix in `dbus 1.11.10` (I use 1.10.*)

**Edit:** Using dbus `1.11.20` didn't change anything for me.
