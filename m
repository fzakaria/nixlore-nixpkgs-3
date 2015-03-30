From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport new Spotify version to 14.12
Date: Mon, 30 Mar 2015 13:55:00 +0000
Message-ID: <7086.c87689302@nixpkgs.nixlore.dev>
In-Reply-To: <7086@nixpkgs.nixlore.dev>
References: <7086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7086#issuecomment-87689302
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it sufficient to add `udev` to `deps` and drop the call to `ln`?
