From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.39 -> 1.40
Date: Sat, 07 Apr 2018 20:07:37 +0000
Message-ID: <38521.c379495788@nixpkgs.nixlore.dev>
In-Reply-To: <38521@nixpkgs.nixlore.dev>
References: <38521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38521#issuecomment-379495788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note you can simply do `nix-env -f channel:nixos-unstable -iA rclone`. I don't think we should backport updates unless they contain relevant bug fixes.
