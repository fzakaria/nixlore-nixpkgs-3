From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postresql: fix preStart script
Date: Sat, 29 Mar 2014 12:07:57 +0000
Message-ID: <2058.c38993768@nixpkgs.nixlore.dev>
In-Reply-To: <2058@nixpkgs.nixlore.dev>
References: <2058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2058#issuecomment-38993768
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is correct? In https://github.com/offlinehacker/nixpkgs/commit/2ea7c908390a0828c8fbfabca70889a78122437f I used the _default_ superuser account, which is `postgres` - so this shouldn't be necessary.
