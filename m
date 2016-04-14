From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2+ weeks
Date: Thu, 14 Apr 2016 16:17:45 +0000
Message-ID: <14595.c210030308@nixpkgs.nixlore.dev>
In-Reply-To: <14595@nixpkgs.nixlore.dev>
References: <14595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-210030308
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, but why does non-`patchelf`ed binary works fine? I've tested it manually in `nix-shell`: right after `--shrink-rpath` it breaks (and this shouldn't happen in any conditions).
