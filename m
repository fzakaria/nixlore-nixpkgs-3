From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Wed, 20 May 2015 12:40:06 +0000
Message-ID: <7891.c103868870@nixpkgs.nixlore.dev>
In-Reply-To: <7891@nixpkgs.nixlore.dev>
References: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891#issuecomment-103868870
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird. I was able to `gpg2 -d` something and gtk pinentry showed... gpg itself started `gpg-agent --server`.  So gnome-keyring correctly is not involved but rather pinentry. What else do you have in your configuration?

Do you have gpg-agent in your PATH?

Also see if there's any file that start with `.gpg` in your home. Also check environment variables for anything about gpg.
