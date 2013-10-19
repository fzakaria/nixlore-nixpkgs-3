From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Sat, 19 Oct 2013 16:02:27 +0000
Message-ID: <1088.c26652652@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-26652652
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second @offlinehacker. If we can run Nixos conveniently in LXC with libvirt, and share the nix store from the host, we basically have docker functionality, but in a more flexible way than docker, since we can use configuration.nix to setup the guest.
