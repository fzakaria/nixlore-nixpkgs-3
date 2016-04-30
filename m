From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Sat, 30 Apr 2016 23:20:43 +0000
Message-ID: <12330.c216001883@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-216001883
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also independently got `racerd` with YouCompleteMe support working (tested with NixOS), but it was super hacky -- I was going through trying to clean it up and make a PR when I found this issue.

If it helps: https://github.com/bkase/nixpkgs/commit/d7999e311b1fa2969ff4f049abbfc746a051adc3

I'm rebasing now and it seems that the latest version of YouCompleteMe vimplugin on master (04-28-2016) still works.
