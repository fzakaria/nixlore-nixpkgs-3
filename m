From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.20 -> 0.22
Date: Wed, 03 Apr 2019 14:27:21 +0000
Message-ID: <58308.c479513271@nixpkgs.nixlore.dev>
In-Reply-To: <58308@nixpkgs.nixlore.dev>
References: <58308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58308#issuecomment-479513271
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes neovim segfaults on start. Probably related to https://github.com/neovim/neovim/issues/9630. Reverting for now.
