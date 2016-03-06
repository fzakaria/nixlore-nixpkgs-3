From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add useful error message when /nix/var/nix/binary-cache-v3.sqlite is corrupted
Date: Sun, 06 Mar 2016 00:35:50 +0000
Message-ID: <3958.c192769070@nixpkgs.nixlore.dev>
In-Reply-To: <3958@nixpkgs.nixlore.dev>
References: <3958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3958#issuecomment-192769070
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ive also run into this issue once, its just a cache of what is on the cache, so the simplest thing is to auto-delete the database and retry
