From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Wed, 17 Jun 2015 18:55:26 +0000
Message-ID: <7891.c112913306@nixpkgs.nixlore.dev>
In-Reply-To: <7891@nixpkgs.nixlore.dev>
References: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891#issuecomment-112913306
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The information I'm adding here probably isn't relevant, but I came across this issue trying to troubleshoot a problem I'm having with gpg-agent.  I've been running my own expressions for lxqt for a long time, but since I updated the unstable channel a few weeks ago, GPG_AGENT_INFO and SSH_AUTH_SOCK are no longer automatically set for me either.  If I remember correctly, gpg-agent used to be started from the X startup scripts when the gpg-agent was enabled in configure.nix.
