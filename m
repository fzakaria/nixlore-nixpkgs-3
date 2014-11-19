From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fontconfig tries to read /etc/fonts/fonts.conf and fails
Date: Wed, 19 Nov 2014 15:11:51 +0000
Message-ID: <5050.c63654034@nixpkgs.nixlore.dev>
In-Reply-To: <5050@nixpkgs.nixlore.dev>
References: <5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5050#issuecomment-63654034
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated NixOS 14.04 with 
  nixos-rebuild --upgrade switch
fonts.conf now points to /nix/store/dwz6cvkmqa4bnkxmmv12qa7nchc3hh5h-fonts.conf
It still has xml:space in there.
