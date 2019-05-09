From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Thu, 09 May 2019 09:00:24 +0000
Message-ID: <59990.c490820165@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#issuecomment-490820165
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I feel that that tool already exists, namely Git. I typically have a branch like `local-19.03` containing local / cherry-picked patches that gets rebased on top of `nixos-channels/nixos-19.03` periodically. It might be nice if the rebasing were done automatically, though.
