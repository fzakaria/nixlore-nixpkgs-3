From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: 2.44-94 -> 2.44-109
Date: Sun, 20 Dec 2026 17:19:16 +0000
Message-ID: <605053.r6431485650@nixpkgs.nixlore.dev>
In-Reply-To: <605053@nixpkgs.nixlore.dev>
References: <605053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605053#pullrequestreview-6431485650
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to wrappers makes sense, thank you!
I also confirmed the update does not conflict against https://github.com/NixOS/nixpkgs/pull/604526 by local rebase, all the patches do cleanly apply. I don't know enough about the rest of glibc to feel confident approving the whole update by myself
