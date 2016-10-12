From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 16:06:34 +0000
Message-ID: <19470.c253258549@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253258549
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess do you have an old commit ID that worked and a new commit ID that doesn't? I just ran `nix-build -A guile` against this PR hash on 10.12 and it worked fine. Running same build against 10.11 now.
