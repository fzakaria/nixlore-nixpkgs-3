From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom on Pantheon: can't delete file
Date: Thu, 01 Aug 2019 18:32:11 +0000
Message-ID: <60000.c517406395@nixpkgs.nixlore.dev>
In-Reply-To: <60000@nixpkgs.nixlore.dev>
References: <60000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60000#issuecomment-517406395
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In newer `atom` https://github.com/atom/atom/pull/19419 this issue should be fixed because `electron 3` doesn't use `gvfs-trash` for this.
