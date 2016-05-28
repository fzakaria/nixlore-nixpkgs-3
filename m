From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install NixOS on btrfs encrypted root
Date: Sat, 28 May 2016 18:53:32 +0000
Message-ID: <15786.c222324055@nixpkgs.nixlore.dev>
In-Reply-To: <15786@nixpkgs.nixlore.dev>
References: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786#issuecomment-222324055
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a pretty interesting idea. It's a bit disappointing though that then the key would be available world readable in the nix store. So owning just one service on the system is enough to leak the key.
