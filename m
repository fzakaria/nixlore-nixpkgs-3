From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Thu, 18 Feb 2016 20:44:19 +0000
Message-ID: <12330.c185911552@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-185911552
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer That seems to be a name (DNS) resolution failure, apparently unrelated to Nix. Perhaps a temporary network failure?

If the issue doesn't go away by itself, can you try running `host github.com` or `ping github.com` in a shell (in the same machine where you've run into that issue)?
