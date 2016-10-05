From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.10.0 -> 2.10.1
Date: Wed, 05 Oct 2016 10:51:12 +0000
Message-ID: <19248.c251642790@nixpkgs.nixlore.dev>
In-Reply-To: <19248@nixpkgs.nixlore.dev>
References: <19248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19248#issuecomment-251642790
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was worried about that in my previous update to git, too. git depends on many things, (svn and tcl are among the not very obvious ones if i remember correctly), and somehow way too many things depend on git.
