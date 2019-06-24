From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Mon, 24 Jun 2019 15:01:24 +0000
Message-ID: <63641.c505049194@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-505049194
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ok, I think I like your first solution best. Thank you very much! 

Since this isn't terribly obvious (at least it wasn't for me), do you think that perhaps a module might be in order? Something like `programs.vlc.bluRaySupport = true`? Or maybe just an entry for VLC in nixos.wiki?
