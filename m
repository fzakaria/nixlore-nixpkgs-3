From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.1.0 -> 1.1.2
Date: Thu, 08 Nov 2018 18:15:47 +0000
Message-ID: <49551.c437101987@nixpkgs.nixlore.dev>
In-Reply-To: <49551@nixpkgs.nixlore.dev>
References: <49551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49551#issuecomment-437101987
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the ofBorg logs often gives enough information to start with.
And FYI there is a community ARMv8 build box: https://github.com/nix-community/aarch64-build-box
And there is an IRC chan #nixos-aarch64 (mentioned on https://nixos.wiki/wiki/Get_In_Touch )

Here in this instance it seems there is 2 errors:
`gtkiconfactory.c:1035: Error: Gtk: encountered multiple return value parameters or tags for "gtk_icon_size_from_name". `
and
`app-indicator.c:482: Error: AppIndicator3: multiple "@arg1" parameters for identifier "AppIndicator::new-label":`
