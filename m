From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 09:00:49 +0000
Message-ID: <11530.c163154742@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163154742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange but that's not quite what I wanted -- the patch above does not present in `master` and adds argument logging to the X server invocation. That way we'll see all the X server flags.
