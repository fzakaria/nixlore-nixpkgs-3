From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Sat, 27 Aug 2016 10:40:54 +0000
Message-ID: <17822.c242909932@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-242909932
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this on top of #11484. This is much cleaner now! I've dropped separate `boot.specialFileSystems` and instead used an attribute (we can do it now with toposort). I also made hidepid to use this -- it's a lot better now.

I'll leave this for several days for discussion and merge then.
