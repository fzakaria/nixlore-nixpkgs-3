From: "edofic" <edofic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Mon, 16 Jan 2017 15:22:17 +0000
Message-ID: <18454.c272890140@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-272890140
X-GitHub-Login: edofic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem is back. I can reproduce it by following the steps outlined in the top message. (latest nixpkgs-unstable) 

It did work for me a while ago though, so it looks like a regression. Did some digging around but I cannot figure it out.

cc @shlevy @rvl
