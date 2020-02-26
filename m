From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 15:54:29 +0000
Message-ID: <81033.c591498907@nixpkgs.nixlore.dev>
In-Reply-To: <81033@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#issuecomment-591498907
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TF did build (without CUDA; cuda build still running). It appears to be at least as function as before (still hitting #48902, so likely requires more work on my side to fix that).
