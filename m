From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Mon, 09 Mar 2020 16:28:42 +0000
Message-ID: <82158.c596634342@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#issuecomment-596634342
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra : the use case is people trying to manage their appimage with nixpkgs,  of generally hard to package or closed source software, and we spend time reviewing and writing such appimages that could be acceptable in such way i guess. 

@GrahamcOfBorg build appimagePackages.retroshare
