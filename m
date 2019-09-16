From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.mutter does not compile on i686-linux
Date: Mon, 16 Sep 2019 17:38:16 +0000
Message-ID: <51133.c531880413@nixpkgs.nixlore.dev>
In-Reply-To: <51133@nixpkgs.nixlore.dev>
References: <51133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51133#issuecomment-531880413
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now NixOS rebuild went fine with modified mutter expression as above. There were several of such warnings which are related to difference of types on 32-bit and 64-bit architectures. GDM and Gnome are now working fine too. I can't tell the difference between Fedora and NixOS now, except desktop wallpaper. :smile:

But it would be better if this change would be applied in stable channel.
