From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 16:44:37 +0000
Message-ID: <74874.c561253518@nixpkgs.nixlore.dev>
In-Reply-To: <74874@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#issuecomment-561253518
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

++ to @jtojnar requested changes here. I actually ran into issues because my preferred terminal program had a wrapper with `LD_LIBRARY_PATH`, it was pretty confusing until I figured this out.

Though this isn't meant to trivialize @Ma27 generosity for helping here :heart: 

Also about https://github.com/NixOS/nixpkgs/pull/74874#discussion_r353121991, you can split the patch into a separate file and apply it conditionally.
