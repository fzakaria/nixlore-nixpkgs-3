From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgraded MinGW-W64 to stable version 5.0.3
Date: Mon, 19 Mar 2018 20:54:01 +0000
Message-ID: <24985.c374372252@nixpkgs.nixlore.dev>
In-Reply-To: <24985@nixpkgs.nixlore.dev>
References: <24985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24985#issuecomment-374372252
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa I last summer split that derivation up kind of like you did, but into separate files. I figured that was good enough, but integrated your extra configure flags, and then cherry-picked @angerman's patch.

I'll get hydra to build this to see what happens! https://hydra.nixos.org/eval/1436486
