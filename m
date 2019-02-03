From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Alias self to res, deprecating self
Date: Sun, 03 Feb 2019 15:40:51 +0000
Message-ID: <51401.c460062296@nixpkgs.nixlore.dev>
In-Reply-To: <51401@nixpkgs.nixlore.dev>
References: <51401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51401#issuecomment-460062296
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, `res` is even vaguer than `self`. It should be `final` or something like that.
