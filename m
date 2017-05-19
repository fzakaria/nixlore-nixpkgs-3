From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Separate NixOS lib and nixpkgs lib
Date: Fri, 19 May 2017 10:52:29 +0000
Message-ID: <19153.c302672502@nixpkgs.nixlore.dev>
In-Reply-To: <19153@nixpkgs.nixlore.dev>
References: <19153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19153#issuecomment-302672502
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have totally forgot about this one.

I agree that it is easy to use nix lib from outside of nixpkgs, and I do that in a few of my personal projects.
The main goal of this PR was to have a cleaner organization of libs with a new `lib.nixos` namespace.
And also to have a cleaner `lib` available in nixos modules to avoid #19899 like problems.

Anyway, closing as this has been open for too long.
Will reopen if someone is interested by this.
