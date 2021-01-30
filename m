From: "cdknight" <cdknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps libvirtd fails since username can't be detected
Date: Sat, 30 Jan 2021 20:24:35 +0000
Message-ID: <71157.c770275551@nixpkgs.nixlore.dev>
In-Reply-To: <71157@nixpkgs.nixlore.dev>
References: <71157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71157#issuecomment-770275551
X-GitHub-Login: cdknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devhell NixOps and nixops-libvirtd + nixops seem to still work if you use the overlay from [this comment]( https://github.com/NixOS/nixops/issues/1216#issuecomment-585652206) (although I haven't gone much further than the trivial examples).
