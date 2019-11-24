From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.7.1 -> 0.8.0
Date: Sun, 24 Nov 2019 12:00:30 +0000
Message-ID: <73962.c557881949@nixpkgs.nixlore.dev>
In-Reply-To: <73962@nixpkgs.nixlore.dev>
References: <73962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73962#issuecomment-557881949
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

@Ma27: I think @jD91mZM2 did mean copying it to nixpkgs like it was done in the other PR referenced in an earlier comment. I on the other hand was looking at maintainability in the sense of crate2nix being able to generate working expressions (otherwise, it seems like a hassle to fiddle with those manually). In an ideal case it would just work out of the box and no manual modifications need to be carried over.
