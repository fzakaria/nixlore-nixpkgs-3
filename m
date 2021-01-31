From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sata: support SATA drive timeouts
Date: Sun, 31 Jan 2021 06:37:28 +0000
Message-ID: <33095.c770335775@nixpkgs.nixlore.dev>
In-Reply-To: <33095@nixpkgs.nixlore.dev>
References: <33095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33095#issuecomment-770335775
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `udev` to toggle things to ensure a hotswapped drive is configured as well.
