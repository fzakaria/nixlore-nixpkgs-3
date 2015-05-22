From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: don't generate sshd keys with DSA or ECDSA algorithms by default
Date: Fri, 22 May 2015 12:06:55 +0000
Message-ID: <7939.c104644908@nixpkgs.nixlore.dev>
In-Reply-To: <7939@nixpkgs.nixlore.dev>
References: <7939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7939#issuecomment-104644908
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the impact on existing installations? Won't this cause a lot of "host key changed" errors when people have a DSA/ECDSA host key in ~/.ssh/known_hosts, and the host upgrades to this PR?
