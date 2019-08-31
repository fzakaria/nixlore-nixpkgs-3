From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/module/deluge: fix directory ownership.
Date: Sat, 31 Aug 2019 22:12:32 +0000
Message-ID: <67852.r282321311@nixpkgs.nixlore.dev>
In-Reply-To: <67852@nixpkgs.nixlore.dev>
References: <67852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67852#pullrequestreview-282321311
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change to use tmpfiles.d to manage the directory layout declaratively was intentional.

The error message looks more as if there are some symlinks involved / cf https://github.com/systemd/systemd/blob/master/src/tmpfiles/tmpfiles.c#L883

Can you elaborate on how your filesystem layout looks there?
