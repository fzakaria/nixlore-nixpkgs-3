From: "rworkman" <rworkman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG 2.0 and 2.1 incompatibilities
Date: Sat, 27 Dec 2014 22:59:30 +0000
Message-ID: <4888.c68192841@nixpkgs.nixlore.dev>
In-Reply-To: <4888@nixpkgs.nixlore.dev>
References: <4888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4888#issuecomment-68192841
X-GitHub-Login: rworkman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now at least, setting GPG_AGENT_INFO to $HOME/.gnupg/S.gpg-agent seems to make claws-mail work.
