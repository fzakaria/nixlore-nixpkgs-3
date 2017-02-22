From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PyZufall: init at 0.13.2
Date: Wed, 22 Feb 2017 12:47:13 +0000
Message-ID: <22981.r23207805@nixpkgs.nixlore.dev>
In-Reply-To: <22981@nixpkgs.nixlore.dev>
References: <22981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22981#pullrequestreview-23207805
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @FRidh is the latest commit good? 

Looks good, just one more small edit.

> do you have a solution for the problem with tests runing with Nix? It don't appear local or with Travis.
 
If tests aren't included there's not much that can be done. Sometimes we then fetch from the repository instead of PyPI. This you could do but that I leave up to you as maintainer.
