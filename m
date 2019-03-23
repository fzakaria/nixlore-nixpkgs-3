From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: implement support for `Match` groups
Date: Sat, 23 Mar 2019 23:40:07 +0000
Message-ID: <56345.c475914240@nixpkgs.nixlore.dev>
In-Reply-To: <56345@nixpkgs.nixlore.dev>
References: <56345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56345#issuecomment-475914240
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing for now, mainly because of Nixos/rfcs#42 (also discussed in [`#nixos-chat`](https://logs.nix.samueldr.com/nixos-chat/2019-03-06#2015881;) some weeks ago).

I'm in favor of that approach and this adds even more complexity to the module system and hence makes the situation even worse. The main goal (making it harder to screw up ssh configs) can be achieved using [sshd's config validation](https://www.cyberciti.biz/tips/checking-openssh-sshd-configuration-syntax-errors.html). I'll look how we can do this for our sshd_config and file a patch soon :)
