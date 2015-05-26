From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Tue, 26 May 2015 06:54:11 +0000
Message-ID: <7891.c105419100@nixpkgs.nixlore.dev>
In-Reply-To: <7891@nixpkgs.nixlore.dev>
References: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891#issuecomment-105419100
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those hijacking warnings are the kind of inter-community headbutting, that makes everybody flock towards free software⸮
https://bbs.archlinux.org/viewtopic.php?id=182889
https://bugs.gnupg.org/gnupg/issue1656

It can be disabled pretty easily: https://gebner.org/how-to-get-rid-of-the-the-gnome-keyring-manager-hijacked-the-gnupg-agent-warning.html

Maybe it would be worthwhile to let nixos users chose between gnome's agent (while disabling the warning) and gpg's agent.
