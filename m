From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Tue, 26 Jun 2018 07:08:03 +0000
Message-ID: <42548.c400202876@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-400202876
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ldd /nix/store/mafzvjphwlby6qbvf725ncp2zp9iwkf8-plasma-desktop-5.13.0/lib/qt-5.11/plugins/kcm_mouse.so`
Systemsettings only load the kcm modules. For me, ldd on this file does not show any dependency on `libinput`.
