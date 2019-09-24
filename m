From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 24 Sep 2019 17:07:08 +0000
Message-ID: <68809.c534654459@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-534654459
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I got this branch working last week. I did have one problem with the xf86-video-amdgpu-git package. It uses fetchgit but imports fetchurl, when I changed it to import fetchgit, and updated the hash, it just did not build, but I got it running with the standard package anyway.
