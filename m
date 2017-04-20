From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: TLS/SSL support
Date: Thu, 20 Apr 2017 06:28:25 +0000
Message-ID: <17221.c295596979@nixpkgs.nixlore.dev>
In-Reply-To: <17221@nixpkgs.nixlore.dev>
References: <17221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17221#issuecomment-295596979
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xfce4-screenshooter has the same problem when uploading images, but only shows the error if built with debug enabled

``GIO_EXTRA_MODULES = "${pkgs.glib_networking.out}`` also makes it work, https://github.com/NixOS/nixpkgs/issues/24376#issuecomment-290379867
