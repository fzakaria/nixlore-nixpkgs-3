From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation about single-user mode and read-only /nix/store
Date: Sat, 05 Apr 2014 22:38:49 +0000
Message-ID: <2126.c39653079@nixpkgs.nixlore.dev>
In-Reply-To: <2126@nixpkgs.nixlore.dev>
References: <2126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2126#issuecomment-39653079
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, OK. I think the proper solution here is to remount read-write, do the chgrp, and remount readonly then.
