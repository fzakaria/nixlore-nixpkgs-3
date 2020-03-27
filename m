From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Fri, 27 Mar 2020 17:53:22 +0000
Message-ID: <78648.c605159333@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-605159333
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra After a talk with @worldofpeace we realized https://github.com/NixOS/nixpkgs/pull/41858 seems more like you want this PR to be. But there's already home-manager's `home.file` and /etc/skel is just a simple standard, if users need more I feel like they're really better off just switching to home-manager.

What do you think?
