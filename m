From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: Switch to Python 3
Date: Sat, 21 Dec 2019 22:33:34 +0000
Message-ID: <75877.c568216780@nixpkgs.nixlore.dev>
In-Reply-To: <75877@nixpkgs.nixlore.dev>
References: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877#issuecomment-568216780
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer did a rebase but unfortunately this is far from being ready to merge anyway :o

@FRidh @jonringer: What do you think of my [proposal to resolve this](https://github.com/NixOS/nixpkgs/pull/75877#issue-354670615)? Currently the switch to Python 3 causes ~22 builds to fail (there could be more failures in transient dependencies later). IMO it would be best to notify the maintainers of these packages as they're the most familiar with it (e.g. also with testing if it still works correctly with Python 3 at runtime). Do you have any suggestions, changes, etc. regarding this proposal (before I ping the maintainers)?
