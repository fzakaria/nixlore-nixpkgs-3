From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ldap: remove redundant configuration options
Date: Sat, 01 Feb 2020 22:26:36 +0000
Message-ID: <78960.c581075680@nixpkgs.nixlore.dev>
In-Reply-To: <78960@nixpkgs.nixlore.dev>
References: <78960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78960#issuecomment-581075680
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deployed this change to a nixops machine and was able to access the machine via `ssh` with a password. I ran `journalctl -f -u nslcd.service` both while I deployed and while I logged in - there were no errors.

I'll run some more tests, including running a command via `sudo` as well as a local login and then report back :+1:
