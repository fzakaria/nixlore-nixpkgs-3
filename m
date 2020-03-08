From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage: move extraPkgs default'ing to wrapAppImage
Date: Sun, 08 Mar 2020 16:57:32 +0000
Message-ID: <60381.c596226638@nixpkgs.nixlore.dev>
In-Reply-To: <60381@nixpkgs.nixlore.dev>
References: <60381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60381#issuecomment-596226638
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a first step to remove, but since your directly using appimageTools.wrapAppImage in minetime, i'd let you fix both in one commit.
