From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: adopt common update script
Date: Fri, 16 Dec 2016 15:00:29 +0000
Message-ID: <21062.c267612296@nixpkgs.nixlore.dev>
In-Reply-To: <21062@nixpkgs.nixlore.dev>
References: <21062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21062#issuecomment-267612296
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 it looks like we could use almost the same update script for both firefox-bin and thunderbird-bin. probably it would also make sense to get updateScript in a separate nix file.
