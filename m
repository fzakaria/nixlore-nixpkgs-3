From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guake broken
Date: Tue, 16 May 2017 12:36:44 +0000
Message-ID: <19576.c301768589@nixpkgs.nixlore.dev>
In-Reply-To: <19576@nixpkgs.nixlore.dev>
References: <19576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19576#issuecomment-301768589
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, does adding `services.dbus.packages = [ pkgs.gnome3.gconf ];` solved the issue?
