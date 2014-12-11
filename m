From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking support in initrd
Date: Thu, 11 Dec 2014 17:08:36 +0000
Message-ID: <5265.c66652515@nixpkgs.nixlore.dev>
In-Reply-To: <5265@nixpkgs.nixlore.dev>
References: <5265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5265#issuecomment-66652515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm thing that if interface renaming is taken care of then there should an option to mark interfaces as required for boot. If no interfaces are maked, then just get a dhcp lease for the first interface.

Something like `networking.interfaces.<name>.stage1 ? false`
