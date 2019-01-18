From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attr-2.4.48 causes various breakage due to deprecrated attr/xattr.h
Date: Fri, 18 Jan 2019 18:27:03 +0000
Message-ID: <53716.c455642213@nixpkgs.nixlore.dev>
In-Reply-To: <53716@nixpkgs.nixlore.dev>
References: <53716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53716#issuecomment-455642213
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll forgo shimming `attr/xattr.h` since it was very few failures, the OP holds what should be a complete list.
