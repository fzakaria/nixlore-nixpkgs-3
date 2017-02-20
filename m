From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add programs.wireshark option
Date: Mon, 20 Feb 2017 12:56:29 +0000
Message-ID: <22882.c281072568@nixpkgs.nixlore.dev>
In-Reply-To: <22882@nixpkgs.nixlore.dev>
References: <22882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22882#issuecomment-281072568
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've been successfully using just `users.extraGroups.wireshark = {};` without any explicit group ID for quite some time on my system, also inside nixos-container instances.

But it should be mentioned that I don't use `mutableUsers = false`.
