From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: 4.13.0 -> 5.0.0
Date: Mon, 31 Dec 2018 03:25:38 +0000
Message-ID: <50341.c450604560@nixpkgs.nixlore.dev>
In-Reply-To: <50341@nixpkgs.nixlore.dev>
References: <50341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50341#issuecomment-450604560
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil do you mean the generated eggs.nix? The entire ecosystem has been forked for chicken 5, so there's not much that could be done there.  Even versioning has been reset for many packages.

I did experiment with abstracting the compiler/hooks/fetch, but it just got ugly.
