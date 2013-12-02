From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Mon, 02 Dec 2013 16:37:47 +0000
Message-ID: <1076.c29633300@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-29633300
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if mutableUsers = false and the user runs useradd/passwd/...?

Maybe we should only add the shadow package to environment.systemPackages if mutableUsers = true.
