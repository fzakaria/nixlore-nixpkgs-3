From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.3.0
Date: Fri, 26 Oct 2018 15:21:30 +0000
Message-ID: <48714.c433445069@nixpkgs.nixlore.dev>
In-Reply-To: <48714@nixpkgs.nixlore.dev>
References: <48714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433445069
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's... very surprising.  as `buildGoPackage` only does `go specific` things, and doesn't call the `Makefile` of the `consul` project which actually takes care of building the UI...
