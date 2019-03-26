From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Tue, 26 Mar 2019 18:50:03 +0000
Message-ID: <58056.c476796269@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-476796269
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point about inferences about other features was more about the comment than about exact condition — that it is not because we assume things about `malloc(0)` but because we assume the things code _actually_ cares about to be present.

Also, doesn't this also apply to uClibc without cross-compilation?
