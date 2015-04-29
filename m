From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 29 Apr 2015 17:06:18 +0000
Message-ID: <7370.c97505913@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97505913
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Thanks!

I don't know what else needs to change in our maintainer scripts and such  to support building EBS-backed AMIs (which must be created from an existing instance), so I'll have to leave that to someone else.

/cc @edolstra
