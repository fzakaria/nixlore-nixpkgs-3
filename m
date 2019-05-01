From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Bump most apple-source-releases to macOS 10.14.1
Date: Wed, 01 May 2019 19:49:29 +0000
Message-ID: <60439.c488394504@nixpkgs.nixlore.dev>
In-Reply-To: <60439@nixpkgs.nixlore.dev>
References: <60439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60439#issuecomment-488394504
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, 10.12's Libc actually has the header that led me down this whole path in the first place, so that's great. I definitely underestimated the complexity here 🤯.

I might continue to plug away at this just to learn the system better—it's looking like we're likely to be deploying nix to 500–1000 macbooks and I'd like to have a handle on how this part of it works.
