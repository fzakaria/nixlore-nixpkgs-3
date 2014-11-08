From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd does not start when listenAddresses is set to an bridge interface
Date: Sat, 08 Nov 2014 13:39:08 +0000
Message-ID: <4748.c62257987@nixpkgs.nixlore.dev>
In-Reply-To: <4748@nixpkgs.nixlore.dev>
References: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748#issuecomment-62257987
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra do you think it is sensible to make sshd run after `network-interfaces.target`  by default? I'm always scared when touching sshd :)
