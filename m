From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Wed, 04 Jan 2017 20:23:28 +0000
Message-ID: <19183.c270476590@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183#issuecomment-270476590
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I used to just check out the appropriate branch, and `sudo nixos-rebuild switch`. However, there is an issue with systemd user services and not getting updated correctly (say, if you make changes to the service definition and rebuild again), but I can't really remember what it is...
