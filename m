From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Tue, 25 Feb 2020 14:40:15 +0000
Message-ID: <80113.r364169641@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#pullrequestreview-364169641
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks quite good, I've added a few formal nitpicks to make review easier for someone who can actually merge. Also:
* I think it's preferred to have package and module updates in separate commits
* there's bunch of whitespace issues, perhaps try using one of the nix formatting tools?
