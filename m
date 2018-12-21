From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: prune libtool files by default
Date: Fri, 21 Dec 2018 12:39:53 +0000
Message-ID: <51767.c449378581@nixpkgs.nixlore.dev>
In-Reply-To: <51767@nixpkgs.nixlore.dev>
References: <51767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51767#issuecomment-449378581
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only prunes .la files where `old_library=''` which is meant to avoid breaking static builds, as I understand it.
